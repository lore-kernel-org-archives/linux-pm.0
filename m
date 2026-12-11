Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998314;
	b=h5RQolro1OPa3xLBOs0Een5ASej5XSok2qIMkc1x2u3NPaYSeBkI8wneRqCh1rci+6BU
	 3wQcCeqVPM+r+UlK2IlxZVzuAmdVou6LUP6IvVq2ek/l0p5jimebVRmUxxvwGgfQZcLUx
	 MR/sTIFlwkKKn+14vVBIIGRCWxjpnCfmMNuLysEsEXbewjedfUwa/FAzHYoetdeVftV/g
	 j0BQAIh/xZkWLfY3x4ktih8ciADXJYXR3L48vQFIl1vsSlGJNB9BVuIdTN7zqXHEcfcgo
	 6EC+h+kum6tJYvS/M3x57Jk0LkL022H1Pn/c79lmQgkXQ50xxzqd6DpeFM1m/zU5bDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xexEqK5TmELmUSBbhB/Y7GmvYJCbmM2O+Mw8UreMeuU=;
	b=B+aAvoNUQAd8//xS2vZvsoICTE3cFjIO10KabPXRakGG7XqhptcP+dVKUZUIgglwvXQV
	 hWPKd62qBucxrc5MR7G85MDU/wlCHtaeACWNNUa5dIi/uf1kHEyfQrQ1nApEmRQqNvVS8
	 kruj7ZLnCWb9BE61pV2oOB3WocrDtLlYjFXD4Sn5O5+DPoO8rR3w6OEoK1JtiFRRYzT26
	 wQvZqO+z4E9PFPBZ3SkLCP7CeEQ2stX5E4O040PUNbSmUlT9YZeJ9nq49xprflUeFEZU3
	 X2t9m/Rg6SpQeaFmQHKCfATwQDed/HiJ0KvxbRjyvznRkcg9r1myH5tMkVmFrKsPNXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KoKqx+WG;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D0960A2608
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D0960A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KoKqx+WG
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a32576da88so527316f8f.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998312; x=1797603112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xexEqK5TmELmUSBbhB/Y7GmvYJCbmM2O+Mw8UreMeuU=;
        b=KoKqx+WGLUDygbFx9Pb3pMhRTOobP0Q3Gf3jC05enKw4oUA/vZacsnW6DdkJABiBjv
         G/VDGcREqlxKgeI/RuN1dwIQPtEY7ZXYu6P6TQ/Podmxk+BsQGRa8WBHIbibbdcdNLP0
         /vtioCHzPIt2nhr+eYuSE8YcMaXxYVQawqr5yOgQ39kYmQVtaPkoxunBpaMDOukDMQsb
         pWcWhRiJtL/T40qFYUvkfxUYuCQTNrtdvasXU8Z8gIKkNXOpulUYuuCmfM67OAtnzbAg
         GjjIphBesvG0oK9vhPNLvUOeuq5HVoL5s4il1petvnFiWAVE98+laVL+JtowJ+IjSPIT
         wbng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998312; x=1797603112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xexEqK5TmELmUSBbhB/Y7GmvYJCbmM2O+Mw8UreMeuU=;
        b=IBBdKFws93wrabba6jziSr+l7otn+m0Sfv9pnCrPH6OZ2UJWn4w+/a64Wm/JqYgjaX
         oDfJfQIo/aOFjRBVFD80aNVEYTWMCqNt0+iW9sF+7s/AEb/Ks4OYgwd5Gjna7NnPk2gF
         4CPrCj9kf7zvEIJPOHOns44hbb7ZGdOBsZye80qaYQ7vP1Yx+n20ojklWhgmRQ/0a5lT
         NdGZoJ4GEBExlIwsnFCes0ySqrHj0xiU6bplWvZzSZnchHpyOD3drGbfNI8dWvVvs0I8
         qjIE6i1Ne7YZ9X5tFXsBmQAK/mWlCqyffjbqOxxwO76gKkVUYUhT/2PtjlIaDcNdz1cA
         WJIA==
X-Forwarded-Encrypted: i=1; AL+hErH1kJiFHuHRnpKjK6SyWMZS4H2AQyYLHreYYmvzHV1rmqyWOeKF/8ERoBdRGGQA1gW6qRMFIAHiLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkvv8GPe0JFQyf/jU7JKXmHD6W2n5TZ5A+z56v9xBlpuLiSLYR
	P8vIp2X9PbUiDI7418OX2UJstBZ6O+rl8ywO83b0nEAr93frAUnp221Mn2rqlt5iuY0=
X-Gm-Gg: AZFdTZd4KgWF99mGtAKMLcQqEDK2oQwfSxrmEiBB96ntR6qw4+68tpKDIAGYWtSS9ik
	ZI33EFo6Y4YDpsnoE63CMQ4z7lJp4oWFMaX70KbWNIotfVf3eaQImMXIEnTZqwZyW0BPe2rB6Qh
	TtrELudGOc+mNUuAZcIiWkl4EvGjHToaCa96bppTBHD3erpV58BupPF3G0ljjgUrCbUj+Qu7kKM
	Gbvz3LVgyAIEx1T2E6ivQRMMQOPcMuk4516c/i2gmDQ7BVdGMVezuXcuIUlTOfN0lglWftmV7SW
	OkYUzRbW+++I7KzNQxwDxwj4y9uerRVn/w+lRexVWgTNaa5p3ztOPTuyScTOoQ3xN8af2SLsrdq
	sc8AUTJ12jYBqEFdt/vUN4LsoF1cdjWABwwYn03eJygls0tQhpyP+xkGMbJ8I3FpQKHzv8Il8zO
	ii96W71b8IE81YiG1Q0ovO/8hkKOEhZK2XtXxN2Y7mXyVB+tYF0DJLbLIcjlej9qTumM1K1PTvV
	ukGztS+AX/dhBWDZ7Y5uw4kM+WxpLV3FBG+rsDYrM5VmGgzPvUizdSS/P+hMb/MHyjGFnZuyBlJ
	Te6HdlEHUpqFljdzMJJBjg25Ae97Nx+0G1Bj5QXEpq/DiQ==
X-Received: by 2002:a05:6000:1a86:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4e33f0346edmr4559691f8f.25.1796998310048;
        Fri, 11 Dec 2026 06:11:50 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:48 -0800 (PST)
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
Subject: [PATCH 16/20 v4] sched/eevdf: Try to push misfit task on a better CPU
Date: Fri, 11 Dec 2026 15:11:14 +0100
Message-ID: <20261211141119.1442608-17-vincent.guittot@linaro.org>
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

When a task is put back in the runnable list, we check if we should try to
push it on a better CPU, i.e. when fair is preempted by a higher class or
the task is preempted by another fair task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 9599645b8cb5..1272226c7c3e 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *
 	return false;
 }
 
+static inline bool check_pushable_misfit_task(struct rq *rq, struct task_struct *p)
+{
+	int cpu = cpu_of(rq);
+
+	if (!sched_asym_cpucap_active())
+		return false;
+
+	if (arch_scale_cpu_capacity(cpu) != p->max_allowed_capacity &&
+	    !task_fits_cpu(p, cpu))
+		return true;
+
+	return false;
+}
+
 static bool fair_check_pushable_task(struct rq *rq, struct task_struct *p)
 {
 	if (check_pushable_short_task(rq, p))
 		return true;
 
+	if (check_pushable_misfit_task(rq, p))
+		return true;
+
 	return false;
 }
 
-- 
2.53.0

