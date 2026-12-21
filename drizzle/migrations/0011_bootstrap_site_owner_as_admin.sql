-- The site owner's account becomes an administrator the moment it first signs
-- in. Managed Google and Lovable sign-in verify the address with the provider,
-- so only the owner of that address can create that account.
create or replace function public.grant_admin_to_site_owner()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  if new.email = 'bicycular@gmail.com' then
    insert into public.user_roles (user_id, role)
    values (new.id, 'admin')
    on conflict (user_id, role) do nothing;
  end if;
  return new;
end;
$$;

revoke execute on function public.grant_admin_to_site_owner() from public, anon, authenticated;

drop trigger if exists auth_users_grant_admin_to_site_owner on auth.users;

create trigger auth_users_grant_admin_to_site_owner
  after insert on auth.users
  for each row execute function public.grant_admin_to_site_owner();