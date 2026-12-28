Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438929;
	b=ehHdZcUUL/+T2tmf49m495E8Uo3gFphpFdQZ2cg3EnX/mLSWyY0wjbopRfVQ53OAFbXM
	 020YZIG85Qw5WkUHWKglqVvnyfqyNe75Wbq50OzaqV+DZ+NoYN1d8igJhuSjSVw2dxViF
	 rXCEPwQGZGBrT8Z4lzzdbEjN88tNEbmC1jOGvocNRZfhq8Dc5hhr+5HZg988kR4zt5eNd
	 EaQaeOm3Qno1iAXfvootVrYSa23rajA7qxs0LLr+DqYILWYzLK7GNfeBquHcjcQCOtc4S
	 tpsiVKpeMUSoBdDQiMlpl1tzVsryam3a6yIoo59nQ+Jv8MrXlFKes2QQQRufozd8xag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438929;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=IdtGXG0Dxu7XMtnPZ4EFNdmHSyDjkCMkqvaUOPXBuYA=;
	b=RJg7lRf8zHxxfY5SEBOfCHcjM4Kd0q1Zk8ObuI6lhO6AU6IDdz0GHZiw4o5XRKtkGoXS
	 GBaGCi5DUGpO5kZp55DNzvRLgegloyYALg7MUMRrbXvBNHx0tA1CribBUcaqz4+pP3TG9
	 bc6fYJnd/aykOzBGxKWvvbW0zdDUqNG4WxWTW5aUT0kS+TQQXry8E0I+KwV3Nmuo4gC2z
	 YJ7tyf5YIrFfjKoMxjNTtzz4xlQNcR8jVhmnTPYlxPj15YsACNLy+2gLYV2OUcgIq9myz
	 6vuWW3SHKcIDREdqe7YdM1TWyqHoX5MaIWwbua1p8gMlJtysU33RW3XkJBabdyYZQPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAFB606A682
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 06:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAFB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-58b241fef40so3882150b6e.3
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 22:22:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798438928; x=1799043728;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdtGXG0Dxu7XMtnPZ4EFNdmHSyDjkCMkqvaUOPXBuYA=;
        b=TNvzc4MfyUD22bo45/JYmllUQXf8Av6M1IYOcml4tlb8448I1Vx1w5F3wtEpzdI5d7
         lyeNbwmFaSBXjeEYVlV8oDjmzkgfhbtYZcGss/DoEJ6hZ/r4MuAg8vr809JsndZOHaxN
         xlmX+YJHiw9pZxq3zIDVinTqJraH6hVhkAkgXNqWXFAMxnQMwuaWM7x+ezT+OX2EU0zI
         6xRCZ76/VLgNCMVo4WcDEBifJXVy27gwvFW1Rruxsv+7XubnQNjd/2M/9rgAXvqjlKfW
         vuLvINZc1nRZ7JJ/jDALPMwsL4IGq4UUnw2AdhiVNJZeXr5ZNfOEgZhMtSwomOXfRO6z
         DeYg==
X-Forwarded-Encrypted: i=1; AL+hErEonJX4rF5mINSx0ElLM2u/t3fDNp8Igpmo4orfGMiml5SWKcBKycckQuuiu3wXt0q3cTQI405btQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEbjeah5xzm8PyJN5v/NXIo/veSn0mF08AXKtlZ1SghWepqEyrn
	4QOXNFRUirL7EdXHtG4JtogiaJ2O53vmwXrjYmhNgAPHJMb3FbndUwhCQapH94KG2kJ9aJtiJKy
	pvaXzmR94RuW14j53Dy58G+dXTDbmnlpI1JCe2L+2B0OhhV7wmvrPZsmiGOs=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1905:b0:4f4:4eef:52cc with SMTP id
 5614622812f47-5899e5aedfdmr15417911b6e.43.1798438928264; Sun, 27 Dec 2026
 22:22:08 -0800 (PST)
Date: Sun, 27 Dec 2026 22:22:08 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b320010.7f7ffe79.20474.0012.GAE@google.com>
Subject: [syzbot] [driver-core?] possible deadlock in dpm_for_each_dev (2)
From: syzbot <syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com>
To: dakr@kernel.org, driver-core@lists.linux.dev, gregkh@linuxfoundation.org, 
	johan@kernel.org, lenb@kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, ming.lei@canonical.com, pavel@kernel.org, 
	rafael@kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1772d1ff980000
kernel config:  https://syzkaller.appspot.com/x/.config?x=1f067a19bb108964
dashboard link: https://syzkaller.appspot.com/bug?extid=e13826b05132a2315fc4
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=163f3f73580000

The issue was bisected by AI to:

commit 37276a51f803ef63be988e26293ac85188475556
Author: Ming Lei <ming.lei@canonical.com>
Date:   Sat Aug 4 04:01:27 2012 +0000

    firmware: introduce device_cache/uncache_fw_images

reasoning:      https://syzkaller.appspot.com/ai_job?id=4817b01a-9ff6-4aa0-8dfb-236b9505dee6

AI-generated root cause summary:
In drivers/base/firmware_loader/main.c, device_cache_fw_images() iterates over
devices via dpm_for_each_dev() while holding dpm_list_mtx, and its callback
dev_cache_fw_image() schedules __async_dev_cache_fw_image() using
async_schedule_domain(). However, async_schedule_node_domain() falls back to
executing the callback synchronously when its GFP_ATOMIC async_entry allocation
fails or pending entries exceed MAX_WORK (32768). When executed synchronously
under dpm_list_mtx, __async_dev_cache_fw_image() -> cache_firmware() ->
request_firmware() -> firmware_fallback_sysfs() -> fw_load_from_user_helper()
acquires umhelper_sem for reading via usermodehelper_read_trylock(), reversing
the normal umhelper_sem -> dpm_list_mtx lock order seen when sysfs fallback
calls device_add() -> device_pm_add(). Worse, without lockdep halting execution
at down_read(&umhelper_sem), fw_load_from_user_helper() immediately proceeds
into fw_load_sysfs_fallback() -> device_add() -> device_pm_add() and attempts to
lock dpm_list_mtx recursively, causing a direct self-deadlock.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=e13826b05132a2315fc4

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 37276a51f803 ("firmware: introduce device_cache/uncache_fw_images")

R13: 0000000000000003 R14: 00007f2e08d808ff R15: 00007f2e08d809e9
 </TASK>
(NULL device *): Direct firmware load for dvb-usb-dib0700-1.20.fw failed with error -2
(NULL device *): Falling back to sysfs fallback for: dvb-usb-dib0700-1.20.fw
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor277/6055 is trying to acquire lock:
ffffffff901f3048 (umhelper_sem){++++}-{4:4}, at: usermodehelper_read_trylock+0xfc/0x2b0 kernel/umh.c:212

but task is already holding lock:
ffffffff90e56160 (dpm_list_mtx){+.+.}-{4:4}, at: device_pm_lock drivers/base/power/main.c:132 [inline]
ffffffff90e56160 (dpm_list_mtx){+.+.}-{4:4}, at: dpm_for_each_dev+0x29/0xb0 drivers/base/power/main.c:2427

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #1 (dpm_list_mtx){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       device_pm_add+0x7d/0x350 drivers/base/power/main.c:156
       device_add+0x4eb/0xb80 drivers/base/core.c:3748
       fw_load_sysfs_fallback drivers/base/firmware_loader/fallback.c:86 [inline]
       fw_load_from_user_helper drivers/base/firmware_loader/fallback.c:172 [inline]
       firmware_fallback_sysfs+0x2dd/0xa50 drivers/base/firmware_loader/fallback.c:248
       _request_firmware+0x1021/0x1750 drivers/base/firmware_loader/main.c:898
       request_firmware_work_func+0xac/0x2d0 drivers/base/firmware_loader/main.c:1162
       process_one_work kernel/workqueue.c:3522 [inline]
       process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
       kthread+0x38c/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #0 (umhelper_sem){++++}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
       down_read+0x45/0x320 kernel/locking/rwsem.c:1584
       usermodehelper_read_trylock+0xfc/0x2b0 kernel/umh.c:212
       fw_load_from_user_helper drivers/base/firmware_loader/fallback.c:157 [inline]
       firmware_fallback_sysfs+0x16e/0xa50 drivers/base/firmware_loader/fallback.c:248
       _request_firmware+0x1021/0x1750 drivers/base/firmware_loader/main.c:898
       request_firmware drivers/base/firmware_loader/main.c:948 [inline]
       cache_firmware drivers/base/firmware_loader/main.c:1346 [inline]
       __async_dev_cache_fw_image+0x7e/0x2a0 drivers/base/firmware_loader/main.c:1460
       async_schedule_node_domain+0xe1/0x120 kernel/async.c:215
       async_schedule_domain include/linux/async.h:72 [inline]
       dev_cache_fw_image+0x363/0x3e0 drivers/base/firmware_loader/main.c:1516
       dpm_for_each_dev+0x56/0xb0 drivers/base/power/main.c:2429
       device_cache_fw_images drivers/base/firmware_loader/main.c:1568 [inline]
       fw_pm_notify+0x218/0x2d0 drivers/base/firmware_loader/main.c:1618
       notifier_call_chain+0x1a5/0x3d0 kernel/notifier.c:86
       notifier_call_chain_robust kernel/notifier.c:121 [inline]
       blocking_notifier_call_chain_robust+0x85/0x100 kernel/notifier.c:398
       pm_notifier_call_chain_robust+0x2c/0x60 kernel/power/main.c:172
       snapshot_open+0x133/0x2a0 kernel/power/user.c:87
       misc_open+0x2d5/0x350 drivers/char/misc.c:163
       chrdev_open+0x4d9/0x600 fs/char_dev.c:413
       do_dentry_open+0x80e/0x1360 fs/open.c:1010
       vfs_open_consume+0x4a/0x350 fs/open.c:1141
       do_open fs/namei.c:4973 [inline]
       path_openat+0x1755/0x20e0 fs/namei.c:5138
       do_file_open+0x23e/0x4a0 fs/namei.c:5167
       do_sys_openat2+0x115/0x200 fs/open.c:1501
       do_sys_open fs/open.c:1507 [inline]
       __do_sys_openat fs/open.c:1523 [inline]
       __se_sys_openat fs/open.c:1518 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1518
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(dpm_list_mtx);
                               lock(umhelper_sem);
                               lock(dpm_list_mtx);
  rlock(umhelper_sem);

 *** DEADLOCK ***

locks held by syz-executor277/6055: 4, on CPU#0:
 #0: ffffffff90cdad40 (misc_mtx){+.+.}-{4:4}, at: misc_open+0x51/0x350 drivers/char/misc.c:125
 #1: ffffffff902012a0 (system_transition_mutex){+.+.}-{4:4}, at: lock_system_sleep+0x49/0x70 kernel/power/main.c:71
 #2: ffffffff9022a608 ((pm_chain_head).rwsem){++++}-{4:4}, at: blocking_notifier_call_chain_robust+0x65/0x100 kernel/notifier.c:397
 #3: ffffffff90e56160 (dpm_list_mtx){+.+.}-{4:4}, at: device_pm_lock drivers/base/power/main.c:132 [inline]
 #3: ffffffff90e56160 (dpm_list_mtx){+.+.}-{4:4}, at: dpm_for_each_dev+0x29/0xb0 drivers/base/power/main.c:2427

stack backtrace:
CPU: 0 UID: 0 PID: 6055 Comm: syz-executor277 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
 down_read+0x45/0x320 kernel/locking/rwsem.c:1584
 usermodehelper_read_trylock+0xfc/0x2b0 kernel/umh.c:212
 fw_load_from_user_helper drivers/base/firmware_loader/fallback.c:157 [inline]
 firmware_fallback_sysfs+0x16e/0xa50 drivers/base/firmware_loader/fallback.c:248
 _request_firmware+0x1021/0x1750 drivers/base/firmware_loader/main.c:898
 request_firmware drivers/base/firmware_loader/main.c:948 [inline]
 cache_firmware drivers/base/firmware_loader/main.c:1346 [inline]
 __async_dev_cache_fw_image+0x7e/0x2a0 drivers/base/firmware_loader/main.c:1460
 async_schedule_node_domain+0xe1/0x120 kernel/async.c:215
 async_schedule_domain include/linux/async.h:72 [inline]
 dev_cache_fw_image+0x363/0x3e0 drivers/base/firmware_loader/main.c:1516
 dpm_for_each_dev+0x56/0xb0 drivers/base/power/main.c:2429
 device_cache_fw_images drivers/base/firmware_loader/main.c:1568 [inline]
 fw_pm_notify+0x218/0x2d0 drivers/base/firmware_loader/main.c:1618
 notifier_call_chain+0x1a5/0x3d0 kernel/notifier.c:86
 notifier_call_chain_robust kernel/notifier.c:121 [inline]
 blocking_notifier_call_chain_robust+0x85/0x100 kernel/notifier.c:398
 pm_notifier_call_chain_robust+0x2c/0x60 kernel/power/main.c:172
 snapshot_open+0x133/0x2a0 kernel/power/user.c:87
 misc_open+0x2d5/0x350 drivers/char/misc.c:163
 chrdev_open+0x4d9/0x600 fs/char_dev.c:413
 do_dentry_open+0x80e/0x1360 fs/open.c:1010
 vfs_open_consume+0x4a/0x350 fs/open.c:1141
 do_open fs/namei.c:4973 [inline]
 path_openat+0x1755/0x20e0 fs/namei.c:5138
 do_file_open+0x23e/0x4a0 fs/namei.c:5167
 do_sys_openat2+0x115/0x200 fs/open.c:1501
 do_sys_open fs/open.c:1507 [inline]
 __do_sys_openat fs/open.c:1523 [inline]
 __se_sys_openat fs/open.c:1518 [inline]
 __x64_sys_openat+0x138/0x170 fs/open.c:1518
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f2e08d30b5e
Code: 08 0f 85 f5 e2 ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 90 41 57 41 56 4d 89 c6 41 55 4d 89 cd 41 54 55 53 48 83 ec 08
RSP: 002b:00007ffce0c03958 EFLAGS: 00000246 ORIG_RAX: 0000000000000101
RAX: ffffffffffffffda RBX: 0000555594126400 RCX: 00007f2e08d30b5e
RDX: 0000000000080001 RSI: 00007f2e08d808ff RDI: ffffffffffffff9c
RBP: 0000000000000002 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffce0c03ac0
R13: 0000000000000003 R14: 00007f2e08d808ff R15: 00007f2e08d809e9
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
