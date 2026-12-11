Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998292;
	b=R436iXWQRw7gU8IvgxhVpfun5Djlm3QEYM2cmchLpDcHyX5SgZ0PMUlNGO+msfW3qSmO
	 jM812MgFezdGVj2l4deDMgg1WvXzlx3TydOhnpwaN+uoH1E5aM3busoAtk2PQIUQiNdpR
	 5nVkdXh/dRKzYb0bKsawai4IXFtoKbn2m4c4X0Bq6MAKXi6doWKl/ogl9BPaEPSITrnoL
	 z5H5SHNVPufbELH08y8ZDqBOqOwFuUeHC46ujuC3N/Y6yZKuTxgbKGnhmrqCoFdpHNqNn
	 3VTDvHJzIb+GcP/M4oX97MJ9uNdMRz1Q4M6dSf0rXqLc0zDcGL5L/aO7hg6ii1h6z+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9DCg8hhjEiMLC2i0f/iN+dnw0QXNhmKGPfphHIGyvxQ=;
	b=5AA9JrR4rxL7P8unuq+9BQUl4tE+N8TkPyoaCJBuAZ3yi5y2mYA+fDuArddmiX6c/Ydz
	 EKdedD01YPB5O3Eq/GGtUyr1FKZ6dboU8CH50Z9pGVwQIP7mR/2kZ9EPU2I0oDrEakr9g
	 lJz+Z8H2A6mEkWqo6mLN8M0CGuVeGCG0isIRd5Jsna+Opf4mmJUSQkigC/3ucmKpeCUkv
	 04TK9W68J5LovejMgzENKOMqvXcSULYKX+I5bqyzSbNPBso9+Cab9jrWva5VWwpBcAfhF
	 0i82Imwxpd1K5NKLB0M2du4NAEZCOF9FjPgbDtxA1m1c5rP0A/AG9brsWvD98tJaUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=leHfbjFb;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6699C606A31D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6699C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=leHfbjFb
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso572278f8f.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998291; x=1797603091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DCg8hhjEiMLC2i0f/iN+dnw0QXNhmKGPfphHIGyvxQ=;
        b=leHfbjFbZQwqzw5s8fJfk439LnISYytqVdvOfZVl6njRPtWSOHWiG2Cn4szdBN6yGy
         TKc4Ml7coE65gT/jJhKtFKq32kKISQQZn+Dh7MMe7srdJI6z5X36UJdIQsz+dlOBy+aS
         aByrrzwZ8Ew1s12KsnM/ATEkhKd38yZHbzJQRprm7ZvXIHZNaSWV32EvBPxjGNkZOyKg
         crUCuv1AQ5mjaJ0VGkRFo3Szfttx906i+15cJnz7Gn4RAYOOk3hOpYD+yNxb2Yd9+4t8
         jh0zqbu6yhGbcmkKC/rakhYHWqTevrb4pAzlpFQ81sn9MHOFI86AQPrRZ2yWzo9XZiee
         7cQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998291; x=1797603091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9DCg8hhjEiMLC2i0f/iN+dnw0QXNhmKGPfphHIGyvxQ=;
        b=cq14E5a8IRtHAkECuL/zuObByv8XlSp8KKc8ugwmQHMhzjPu3JWYSOQHwLB6GePq+P
         xgWsPmScXVCYFD3evI67SlSevB7Uxx4eMvwqUYFFDKVonumzh9Q/1WZzZlI952XE/zjY
         7sacICqsySaQQUPtxrBu9U4eTVILAdEwLwb9RmVE8ar2vGC1r7XhP5JaVryg6nhaLNyt
         FIpnOPM94h9uTj2vwU7B7lmb82XnspQRy9wMrHoOLt17sb9I5bn0P9oVIOwHa5tb9o4t
         Q1XoRs0gjaedCjVwJlQrT9ueXXJqU3756EVaENKrBgIY9VJqgm6lrvDbIHjdoWBBNpDa
         cTTw==
X-Forwarded-Encrypted: i=1; AL+hErFUO90fH6B+8f0AYuIsIzAkbxrFtT6cdwdCWhlMmSs976yqQtdtKQzLoFrLGOOXLOZdPPuWxY5Mfg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtirAHko/MbMD72ceueyt6fj4mcAS219f5sAQpWFfq48bYRzko
	6rFEAMrX/1p8R/wZ+cU0KKYHKgf/ixX458GryTP8+7X4+UlleCRLvPdNLnfNJnE0eOA=
X-Gm-Gg: AZFdTZfT+xnFOIadEwu+9nQJbB2z7z53kchvgw4eVTPKl3W0QVp9z9gaAe8eQL5qSS9
	usVGtfomQ7owt/Zk/rj1cDzl3tqZoVskCayf+e2Mkqr8aUBKokooBA1oL4BLQdsDjqDiTBVGylh
	BIxJvzFAmLu50qRE2cfw+mu5xu+ZerGz+tLbLME0Ll/1PS2sdXCrqxZJghIQi41FwjbUtZF24gW
	AnCGj+xjY7nFbfEGDRfVZZj0vY6VGjRROqkiGpGoW4pzdmeTgTH4JEIZLgxPYr3T75ECINgE351
	CfhwQQq41JDNLfHZ8tCn5/Uxm4agR3kHyyhWV55nmfJkcIgyR0YxfVnwycKaNFUmDKtWTyXgJ7I
	bz9nszQESuyi95XoH4Uc2t5qwl28JdOyGoaR+DvvYEIbxZKBGvJ3wdHDlpo4jvnjbrhzgpESfLG
	wBW3GKKjdUkjPb3JFPDlR5cXgBddtALMc5RHsnleoh7EDNuAO2VgrCHpSik174gfxX9dpDf9vff
	TZKJ4hZaoJSMzfBXxX+1saVdaW4Qfg4rSar9F2Y+Ar3AgIBSIxwcsK7cjidlKDPVoPWCyO61D+p
	uDOCv7TJsiM/clWhbFpr3w87/8hNkX4dveTXJDd6KHjyAXOxuHNg1FscNW+Q3mQk4SY=
X-Received: by 2002:a05:6000:454f:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4e33cca1122mr3835640f8f.15.1796998290561;
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:29 -0800 (PST)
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
Subject: [PATCH 04/20 v4] sched/eevdf: Reset lag at wakeup when migrating and prev has been idle
Date: Fri, 11 Dec 2026 15:11:02 +0100
Message-ID: <20261211141119.1442608-5-vincent.guittot@linaro.org>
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

When prev CPU entered idle while a task was sleeping, we assume that the
latter received enough running time and the lag can be cleared similarly to
what happens for a negative lag.
While migrating the waking task to a new cpu, Check if prev CPU entered
idle in the meantime.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 6a7c7f1ce772..b0bfa5d98760 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -914,6 +914,27 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struct sched_entity *se)
 	return avruntime - vlag != se->vruntime;
 }
 
+static __always_inline
+void clear_entity_remote_lag(struct task_struct *p)
+{
+	struct sched_entity *se;
+	struct cfs_rq *cfs_rq;
+
+	if (READ_ONCE(p->__state) != TASK_WAKING)
+		return;
+
+	se = &p->se;
+
+	if (unlikely(se->vlag == 0))
+		return;
+
+	cfs_rq = &task_rq(p)->cfs;
+
+	/* CPU has been idle in between so the lag has been removed */
+	if (se->vlag_seq != READ_ONCE(cfs_rq->idle_seq))
+		se->vlag = 0;
+}
+
 static __always_inline
 void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
 {
@@ -10098,6 +10119,12 @@ static void migrate_task_rq_fair(struct task_struct *p, int new_cpu)
 	struct sched_entity *se = &p->se;
 
 	if (!task_on_rq_migrating(p)) {
+		/*
+		 * Clear the positive lag of a waking task before migrating to
+		 * the new cpu.
+		 */
+		clear_entity_remote_lag(p);
+
 		remove_entity_load_avg(se);
 
 		/*
-- 
2.53.0

