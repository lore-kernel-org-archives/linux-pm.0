Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773607;
	b=IxxshHTwK+FhvDF9m5rk/8ixxPvC8GAhz/cjK1nbh2eylQ9BaTUl82EXimgr2j205hAw
	 dWJGfOJ/SSpByJxDeETcw0rTzRpnnyk+2mNBcQ9+6RnGxreWuwHK0tjqXZZ5kF9d8QdDB
	 aU+GPg+ecUMn8cULcgZ1sPwxknvFv5fMpFVeoSnuetYjvAFy8/+ENqTcYN50H6y6HOmfg
	 tpKOBFcUYgq6aS6W5podvj6V1anUMZrbkWdyQ+ifnYjoDom3uEukBpEDaxC04Y3RdD6tr
	 qMWfUh4Dfkuk2YplbUdOfsKXYa8tXj1+X9pFeIXIUfW2kNH2Z34CGJNF1pa576Z1ZxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cmOQ+05LTbkJvrfMelAWzQLARKLok1SNHoPyrW/W68w=;
	b=zxoae44LP2UQE7rswyQkaJgfE3Q1D9UnQKLMyUgPmhpaMhPjh1MAAqj6arAd5mnfVJTy
	 wEleFZ23HFe2yrgBhXhr5SpT2YIou67HdFPJvLLwPOqExSRDOFQc0HYz86knMrSKBYUUg
	 7di0VGAqVOL/5zAF7MLoRDnxhfS8kj2IVkSUSMF4+HgMahbVm7bZ8rCPIpM2ozEptL5vr
	 bfT+KX05RKBorIk3e6QSNP+SL2bnyDEQSTlRL2bkKN/n2/W76UgJ1JIxkTTOhQIp0MZAu
	 KMzydspCFKfX6CKPwkwNZ0pUkFgJYT6YV4tuHI8Oo0qh+2RfYo3n4UbO9PWqOPQnSWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pIvps0V3;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01B6606A31D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 23:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C01B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pIvps0V3
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so633424eec.0
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 15:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773606; x=1797378406; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cmOQ+05LTbkJvrfMelAWzQLARKLok1SNHoPyrW/W68w=;
        b=pIvps0V3w8lzoCpqQZJv282gcQKtrWnlGmbXPSHii4o8hgSoKyq8uCQsc5T+e5LBRY
         ho91VGcZEe34GK1gjbpoltz6BZXrmDPu9uuvYArdbonsuuja/Uyycmg1gMxuobUXJzXZ
         d+HR5BPWnoKl7tn2++e7pZX/Nys/6o8Uir9GpvDMCaszEtwlXCpF/mVp82nMMLKQjAa9
         3kpPj8bKVRFNqQJCWQzv64vlrpF1NyqLqs0pXTdJRxIebdSLRlwtcy7rudQ8e7BOUJsl
         0x71M/3BueptHO/M8aQIeyK+k7sylZZ42apoXzEIiptM7ehM+E7IVVfALarIQKNSVZ8y
         fAJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773606; x=1797378406;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cmOQ+05LTbkJvrfMelAWzQLARKLok1SNHoPyrW/W68w=;
        b=G+mNmJjQCMKuUF8rEVPbxgnBgpy1X/ITen1StzSSAvkDymt0aAhDKwE5FMPopXNsb/
         +lguhbjF3ZOk6iDDxmlTP/sUjSnmWmtkFFbdN0znskWELL0midKfrTD/QbC6SdyLbeup
         0dE6ZMKCSRkxkumPx4bjx3Z7+WaF25GSHKT/let+Kh/x0ha9xEE8RZYRC7HePf6EDsYg
         c61cDdiaifCj1JEak6GM6SjW5RfBORzDuKPvBFyuxR4CDZJbaP81yINnXspysbl43s4r
         diVOqvGJoGZrSkwdwpkxD803EeMSFLepwxkyB1jwPHzFdbkRFY+J2md0S7CVi/CEtfkn
         /xxA==
X-Forwarded-Encrypted: i=1; AL+hErGo3zr8NNoJj8vsSWu8OBc/oxjhwC56YWSm20yFM/WZPzo+5jrNijxsG0g+PlCtNEeFE5NY88wIMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjLPL5jC4T2o48jg/48k1R/bCN2VdNfAlZEjSNFDKu7jvnSARO
	koQITjlJHnOVdZ978IaIwN5NjiXlihsb3ljMkjNGgYAtskl0kyKJZL7XNif4nQssOs91SR4IORE
	E3onRAKskZdn+pw==
X-Received: from dybms6.prod.google.com ([2002:a05:7300:d506:b0:387:59d3:9f0a])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:1609:b0:386:c5b8:960b with SMTP id 5a478bee46e88-389bc355cefmr770544eec.17.1796773605507;
 Tue, 08 Dec 2026 15:46:45 -0800 (PST)
Date: Tue,  8 Dec 2026 15:46:33 -0800
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234632.1190357-4-wusamuel@google.com>
Subject: [PATCH v2 0/2] PM: suspend: Clear events_check_enabled and unify cleanup
From: Samuel Wu <wusamuel@google.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Rajat Jain <rajatja@google.com>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Pavel Machek <pavel@ucw.cz>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

enter_state() only clears events_check_enabled at Finish, so early
errors before Finish leave it set and can cause bookkeeping errors with
wakeup sources' wakeup_count. A stale events_check_enabled can also
cause subsequent suspend attempts to spuriously abort.

v1 cleared events_check_enabled at the Unlock label, which was
insufficient in two ways:
- Several early errors before system_transition_mutex still returned
  without clearing events_check_enabled
- On normal resume, Finish falls through to Unlock, clearing the flag a
  second time after userspace has thawed, which could race with a new
  /sys/power/wakeup_count write

This series splits the fix and cleanup into two patches:
- Patch 1: Move system_transition_mutex ahead of the early checks in
  enter_state() and clear events_check_enabled before jumping to Unlock,
  leaving Unlock untouched on normal resume.
- Patch 2: Make suspend_prepare() forward-only with new enum
  suspend_stage, and extend suspend_finish() to unwind from the last
  completed stage. events_check_enabled is cleared at one location. The
  resulting call flow is:

events_check_enabled = true
enter_state()
 |- suspend_prepare()
 |   |- CONSOLE_PREPARED
 |   |- FS_FROZEN
 |   `- TASKS_FROZEN
 |- suspend_devices_and_enter()
 |- events_check_enabled = false
 `- suspend_finish()
     |- TASKS_FROZEN
     |- FS_FROZEN
     `- CONSOLE_PREPARED

Changes in v2:
- Replace the clear at Unlock with clears on each early error path while
  under system_transition_mutex
- Add Patch 2 to unify unwind and cleanup at one boundary
- v1 link: https://lore.kernel.org/all/20261129035220.1079109-2-wusamuel@google.com/

Samuel Wu (2):
  PM: suspend: Clear events_check_enabled on early errors in
    enter_state()
  PM: suspend: Unify cleanup in enter_state()

 kernel/power/suspend.c | 79 ++++++++++++++++++++++++++----------------
 1 file changed, 50 insertions(+), 29 deletions(-)

base-commit: 2be919e7ba510b63c0bdbf50b18dec8bb2568687
-- 
2.56.1.987.g2ec0ab4260-goog

