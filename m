Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998314;
	b=FXLMqq2Gigjgb5k2k5P/6jTNaE43OsoRMNXwtdjhIIuEtJ6JXKKNc63dKIyJC9gB91P1
	 7j0EmDd5hz5qKM+U41m5VjrLTTzuMvpFw08SJYaWKvaurK5p2L3J93FBzZwe6LWmv4/V9
	 0tjmkM7D4OG+k01f9/iC2h0N2hUq8MIFm+389tvGGkaNIuhnlxm1jkAJiIuCP5zWsAmMk
	 +HtXfgp0XI7SpCWd3XaypOW2UUrmjhghEnRhzvz2OlDk7ZI7x2U4Vvu85lAIhmlOIPh5r
	 JEJvvilTPckqhEhYfhn0qYJCj+vRO05hVVE6N6mHTDuO7SwuygPHU3ex+YIz9H0nhcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X79JIj7LVOIu0cN0OajkH7SoCoh/Hir8ARNITntmmHc=;
	b=JsB75fXlbxW0Y7PJ+LDfS82P25pVS4RzPx+dysEpyPhRfO/YTyZaVLtBZqXjtv7Y5jME
	 c6dVrz5wU0ZnDteixw96QhZAJagnpLRMFuOl3YmN0IIeO/xnM05QltT9sCsUHfSsEH7iH
	 kBqbN68IsheIUIaV9E9vKKLrgCEuJRMXI9XrTR8CvhDazAlEPqwBVxiZ7fHJSGNAIaEQq
	 OTVbGVbouAagQxpYfz5k5/+PsTNsASD5NQrUo6Kbo+UzSPM5CHYOcR6E2r0zF4dGKFPU0
	 3pKdrSnespzHvH/cwiCpqwP/n8Gd7Nuo2xbUKX63Nqn4lc3W00iTNP2lJ7x+ehZTOFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lUtfmBCx;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A190760A2602
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A190760A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lUtfmBCx
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so547174f8f.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998312; x=1797603112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X79JIj7LVOIu0cN0OajkH7SoCoh/Hir8ARNITntmmHc=;
        b=lUtfmBCxrO70ZQUdswoKnqGulRJWROocgwb4dZBnRKMUdcvC0aUvLNTLFx0NuX+897
         okwcTsOLj+LUm0hWFklVYlaWFusfCk7/5V9iKRaDvUEwd9ajnVMJeGMATaB9v3qqD3tq
         bHglBQt8Sqo8CizT4NWdYc+dTd08tmRybj/cwmQoggvPLAwnXl88uomGR5YmeJ2KE416
         1E31e3y/9QDRmuMruyu++ZhJsscp5nSWJChjw7Lep+9cz56tjZcIA95Qv+qQhKRPauXt
         cga6J/lTdF80HooMKRqLtWdYPQBwvJq/y2Q0AgLne22uqoogdNLjy5ljQtbtgJfoijLE
         Qk2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998312; x=1797603112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X79JIj7LVOIu0cN0OajkH7SoCoh/Hir8ARNITntmmHc=;
        b=1Od5IFE1HBaoAanBKD4EmH5+xwlhiwhVHQbXtreGti4e+70uP3Rvc+aOud3EFR2X4J
         FNNteA46NyruF8OgQ9dXNtqvHXcPFzoLomdw7xiCsxFQmTNM3JJXI53v33E1CSFOGDsq
         F11aRAfKKFQNLqlJ0bW56Piqao9B0SGxs87oojVXJ/s3yHjxR9T2J88AzMszyHxIZyT2
         T6J0dObYu0cH/xLRYPg0+fPwbKY7zjENDkwn9y8SEyuFMXtxrJSbcQN+XRRFbaPv3mR+
         O0KbP7TxmAWLnBfmxm2KZeC6hq3Bku6/5eX/dY65lwTJWv/nz35zWJ1HG/lmyCxjpNTC
         nwGg==
X-Forwarded-Encrypted: i=1; AL+hErESDHsAZoZjnw1TzqmAhZ0217Cm4/GQ/Bg8oKXB5yQnASH8ZU5X42HIvd1wA3WvWoZPGhB7xoJ7Uw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+tkFZXsJmU5bbBjwO9FqnxxGeIRd4SHTjM1JOUUIIVsVtPK5w
	hj5kcay33HlcJW5qMfzTG1zofIcsIjzAqp3A6S328LH2QXniqlXoPS+cXMzUjx0f6NQ=
X-Gm-Gg: AZFdTZd3la/nriuhwH0bnzPrYGpml5WIEXZWFWQk/KV3B6LsovA99akqlWjort1q87S
	BpHYwZ85FFd0OWWhGqjSIPcYTCrAvE4gvL4mJU/WWdqDpsG5llbU4G1YKoQhwgiuJdDP2cXhMev
	5lwYA5n766dpeZeUt4Y/fnmlj4/E+JZbmEYIErWXbkhXTYtxzmkgTLt45Yv+LtKh4LRcb2Owxux
	ZXxqfagS5zp5IOKr/e3yeYF5mWf70EnBhcV1pHFMvqTyzwMQVneHGuVRhhfMZILoIrmgeNRI5wD
	eSJeCxi2WCQn5dFJO49fjkm9TuacWint38Un0JLTXtc0O3YI4zsatZ/xo/jboLm6NStn+O6OCf9
	58HVFw1J+vGx6HSsm0r7S6aYY22ElOqAMnXSFfbnQxbxFXImYH5sI5orw3kAwdG+0UsteWr1SX3
	CMEP7lr7GH4hzrt5rzF/TtsEOO9yGxKfDp+euBjG6SkmDo3Jm00frWsOu/P9yRkn4jQdPRUbvAI
	/ZlEg+tGH+7KlvsehjS0PqXA+OkKUEX9nJlNpNFA1i4Hu6NqXbYFJDyA3hQiQPUiAY4u2Fi7tjD
	fSosii8lfks54y9fvlRMhzMNm+bB4z/GHK9DKf4qJJpcQYE=
X-Received: by 2002:a5d:4bc7:0:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4e33d64061bmr3752870f8f.31.1796998311998;
        Fri, 11 Dec 2026 06:11:51 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:51 -0800 (PST)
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
Subject: [PATCH 17/20 v4] energy model: Add a get previous state function
Date: Fri, 11 Dec 2026 15:11:15 +0100
Message-ID: <20261211141119.1442608-18-vincent.guittot@linaro.org>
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

Instead of parsing the entire EM table everytime, add a function to get the
previous state.

Will be used in the scheduler feec() function.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
---
 include/linux/energy_model.h | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
index c909a8ba22e8..89cf109cbca6 100644
--- a/include/linux/energy_model.h
+++ b/include/linux/energy_model.h
@@ -224,6 +224,26 @@ em_pd_get_efficient_state(struct em_perf_state *table,
 	return max_ps;
 }
 
+static inline int
+em_pd_get_previous_state(struct em_perf_state *table,
+			 struct em_perf_domain *pd, int idx)
+{
+	unsigned long pd_flags = pd->flags;
+	int min_ps = pd->min_perf_state;
+	struct em_perf_state *ps;
+	int i;
+
+	for (i = idx - 1; i >= min_ps; i--) {
+		ps = &table[i];
+		if (pd_flags & EM_PERF_DOMAIN_SKIP_INEFFICIENCIES &&
+		    ps->flags & EM_PERF_STATE_INEFFICIENT)
+			continue;
+		return i;
+	}
+
+	return -1;
+}
+
 /**
  * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
  *		performance domain
@@ -375,6 +395,18 @@ static inline struct em_perf_domain *em_pd_get(struct device *dev)
 {
 	return NULL;
 }
+static inline int
+em_pd_get_efficient_state(struct em_perf_state *table,
+			  struct em_perf_domain *pd, unsigned long max_util)
+{
+	return 0;
+}
+static inline int
+em_pd_get_previous_state(struct em_perf_state *table,
+			 struct em_perf_domain *pd, int idx)
+{
+	return -1;
+}
 static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
 			unsigned long max_util, unsigned long sum_util,
 			unsigned long allowed_cpu_cap)
-- 
2.53.0

