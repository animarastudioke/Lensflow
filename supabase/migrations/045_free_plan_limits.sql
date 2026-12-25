-- Free plan: 5 GB storage, 3 active galleries
update plans set storage_limit_bytes = 5368709120, max_active_galleries = 3, updated_at = now() where slug = 'free';
