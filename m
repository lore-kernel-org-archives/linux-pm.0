Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998302;
	b=lrkpLVnb4EyyG51LadzGZ7ofA7gEzQXRjeOfdoBFwhKM/YpCHjwK4HTHpV5YEu/1df+D
	 imP4N2KgTFjsynZw8ec7yNY7O0laFpz4Os7k+Ny0PS54Rc88sRKUz/6s9x6vUXqWY0Pyd
	 HoPqAZyeE/sDrhiBIqCqAK8RFPSpcYwinQsLakVmJTJqVchTSoxra+pu5GxTXRS8n7u6y
	 885MP/IEv2HHQ7Hfoy445RBc7z9UPDKpvZ6zlsfTJpFGW6jKSO+CRYvfYqhcAl9zq9RDB
	 m9WbKjer+BLLWlMwQnFKl8O7L2q4+nZCdlGzQ5oqEVV/oXCNK/VtZGcJ4m0AmJt1RSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MNooAzm9gH8NXvF1tA0tN/qevivkbUvb2uObTf3zrnI=;
	b=eQ9V9zrN/pt97eD0IKBeYl6IU42J1b4qn3E7x6sOjjtyYPoVl3ceWe9KEffzXhEDD6rK
	 w/GpexC66+MI4omV8UcK8OwV2y3UGp4CUDWHVjFhRJvq3PezumfgWtakLeaFzFHFJD0l4
	 2La+1YOaVI3fIWNGylfyby1qXETCrBD1g7DkGXUHaoix7WeNx5Hz4LcRgNt3NOg7ztdLM
	 O1QGQN0QvzSOfoPexkUyaWi7C8UFuZROsOG/Tc8cKVbZILVT72eeL2wWCQlhRmVS47/mz
	 eBHAYWA5XTCgtg8Z5jYkb52PuQEPVgVSMGBsTNq4or47F/dneV3KosQKarZb66/1Liw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bgqPHLGr;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4146606A6AF
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4146606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bgqPHLGr
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa5103so564387f8f.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998299; x=1797603099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNooAzm9gH8NXvF1tA0tN/qevivkbUvb2uObTf3zrnI=;
        b=bgqPHLGrkFvlV+tA4zxcWeCopvTPPqtJ4IdmSqQD4TdhSuVSsBnmAGmwU+ED0MI0El
         oaYUCojvq/dzFQLqT1qfd/bym6s8eMLRtvqnsZT66ZuiTUSEipWZzukgO93fPLgvWHvZ
         OInzgz+YbKBWVrUoRPgz1dct3DDIt/q4E7G8bKEFQ3sTv31F4G2YXcvp76bIAgn0FJ2Y
         PlOuZXzUgxmZymOgkHRcp8lu6Dcj5JQog3IHiX6OQ5NtwKdIUz16Or1JvMftP+5UOir6
         vKtO0U4RzGN8ATJfRpdlmLyykYBUU+FUiDEATou+McUz+BTHhOigw9g9ldDRM/N1WiAa
         ZXXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998299; x=1797603099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNooAzm9gH8NXvF1tA0tN/qevivkbUvb2uObTf3zrnI=;
        b=PKhI6nqrUwUajvtZ/+SK4/hnsS2C47bFnvltzN1LDbJ8PxmqaIvg7TivPz+Cmn7qgm
         XtLqw8PcITk2N6GDJAZyr+rTokWOdHTtz790WD0cS5IVgt8iSi9i577YN2grY76qmLI7
         47dfd8v3xcFSeW98acUdt697hPnYyxRtMNq0T6myhKeH6zqNI7XKANu9sLvg4rnVSew1
         v4Zj8eAIt5UOBiS6nWw4pprHprb8RR6DkWurvcNSuMt7gSDoUYv0iNKYe+UGgcyqnmXy
         0KyIXT7EzRRYmUKhTZ+JdlK9Js2L8Wk+T+NmhUHlTRoV58JtKO2lJc1vSKdY9MRi/cW/
         UOaw==
X-Forwarded-Encrypted: i=1; AL+hErHeKa2X2lzYdXu0YkZorc6gUR0dLnFQ2JbJWX5tYWYOjeqtjIV1rzWJSDDgMPbYG0KqgWZj0tn5CA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzWC6VPBP37DZyzUX6eexvOokfK388eLX7AtTaMLWhl6J8DqP2
	zBhtKrwFfj85fIjZOMhjqqAwVhSWbY4MlmIxra4ghjRTL9WWZDQshHggn35fpVfmnAA=
X-Gm-Gg: AZFdTZcX2YwCuL0j7RdFYGPPKLy6MQHWlr1dH7dCHqkRjFf3h4b8935U95IptYCtTBE
	UUZkDwmvcitoeQzBvjLymZWbCONJfP+uACZXXBgR7TZLI2QU1E2bjOV1ha5UrbfC4k2sIwL6ZcD
	l1xEfW2E5hg7kRFs2F86vKlUFwa0YXRrv+79OQ9Q1VNVU5vbus81OE57WtIHrpRc9j01yargeSH
	4kX4+mzXn6H/vBYoCJgNscOHJSP3pc+mkLITeRj2vWnvT7sosn8l0Zvqjr9f4d0yTi7IiahxEcO
	xutzy3ERK9MemO6VhZ5Pz+rrVEpZ+HxK97eAhlpuI9Cn56WHn9pXvuQ9cnzDB7pQk12NZhzhAXI
	DTFiTFqemG09bCxYZjCnsr135R4UiVXy0DytMhvsNqyn4/+aDP8FSlmcD/Qeetpyo1liDCekLV3
	wIljNqcM5S5nZg2aKG0NU2QMZ8lQTKNH7yuXEE/dI+BSiRH8WaTqyYevy3JVQBcqXUVIxXs1Vx0
	QG+KviZcWTVGIR+zF0GQtM7s7ZrwnkETzRCblQhsvQit92HO3/Wla8JnCXaXGytIRjT1jZiCNcA
	WnzEZvKK7Z3mPOKc/ANBGo2BGASmValkiUHsUkszGTn1YQ==
X-Received: by 2002:a5d:5958:0:b0:4e2:157d:9ec with SMTP id ffacd0b85a97d-4e3400963f0mr3359870f8f.43.1796998299132;
        Fri, 11 Dec 2026 06:11:39 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:37 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 10/20 v4] sched/fair: Support not wakeup case in feec()
Date: Fri, 11 Dec 2026 15:11:08 +0100
Message-ID: <20261211141119.1442608-11-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With push callback mechanism, select_task_rq_fair() can be called for a
task that is already enqueued. Take into account this case when choosing
an energy efficient CPU.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 018e8103a157..00cc24580325 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -9633,9 +9633,9 @@ cpu_util(int cpu, struct task_struct *p, int dst_cpu, int boost)
 		 * The additional check "current == p" is required to further
 		 * reduce the race window.
 		 */
-		if (dst_cpu == cpu)
+		if (add_task || (dst_cpu == cpu && likely(!task_on_rq_queued(p))))
 			util_est += _task_util_est(p);
-		else if (p && unlikely(task_on_rq_queued(p) || current == p))
+		else if (sub_task && unlikely(task_on_rq_queued(p) || current == p))
 			lsub_positive(&util_est, _task_util_est(p));
 
 		util = max(util, util_est);
-- 
2.53.0

