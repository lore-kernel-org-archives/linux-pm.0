Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597227;
	b=mNB5nn3Ho2HeGqsfcClxeYRsEFAhdIFwBLj4g4kfCHedEN/gkpjEQjGP5oI0Nhh3EPj1
	 AKbxuEAaSnTyMqbo7D7ScikUw+7Vg4hAlxZ2j6l81VTRNqi8CtGJCHLDMhygKduirFqrs
	 kKg4Rnk62117oOT1C80pLEU0pGZCRAEd2qcGQtRPO68Ab6NuAi5pLKEksrxTiMeqEb6pa
	 JMz4HB7o9hZv8imdpDSEi+xZXhjV31h8WOi0rdLfVZwOEK9xOTxZVPLhjwyWqIwfVcfTr
	 nyKSaovwuagoz1fZejVTVNzo7VW9Pf/CESeYQPzvk4uxsQ68yd+0yAe7bkWXMNUpryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Comparison:X-Evidence-File:Content-Transfer-Encoding;
	bh=bmN3fUXAuI2N0UbYAgU9UwLRj34jyabkMY1nbEhBJqg=;
	b=hfhLc4jhX8/Xc90JEp+bdgdIDd2nN5obe542X3D+QYFEuVl5fIeOv6mx5kZcDeWYDqGZ
	 QkzmN+DB6oxuCnxLn+1Qg0rxF8/Vhw37A+dw/NIeljdkQdg+lB3CKBggdm5+8DWm8dthg
	 HFaATHGKx6OcxxZUsbiurS2t2ulCciSG6Z+MhELyzwIKfzaobLXp5gBJszrClsw+X6jqB
	 Dl8aIsOEu+thdqzBvgKq8Jh3M/gJvIr4LEU31Ec3ULes/wyxZulAE0XnsoIff5t3C0sSG
	 Bl7eGMQLle1w75GVN9PnNN7OsB1LtPITHBzBDz2rGfd6m9geC8OsoroJQbItH6i4ZMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRCJPI+W;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35514606A682
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35514606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRCJPI+W
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so988040a91.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 04:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797597226; x=1798202026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bmN3fUXAuI2N0UbYAgU9UwLRj34jyabkMY1nbEhBJqg=;
        b=uRCJPI+W1l80dG+QJQ3I88RihrZvJifURMmICrRihxYhgqeWs03CZGYRzX4sAdkLdJ
         fv5+O+vE8cOBNc1cYP56M4zwj/VOE6oGWADQmsmHD2i0XcGoo6B4G9fqQEIny6y0LF0L
         yr1RUSW+JLBTj8DpB7jL8Fip9COcBydbdRbc/TTiBhDB9jVuYEjs2Ht/TSDkGFA4n/9O
         L6rGzAdOziWTS9Nhg3yzsfJW9rw0EkQOLhmpZnSBpSOszJ+Bt/RO2OkzJqIND7RMwdDB
         NLOppJPpLlS3fgoOKAAV/+0fXkMppuuLYxznCJLksTl3OMja+rN0GLBb9MQf7h62qS+u
         DBpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597226; x=1798202026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bmN3fUXAuI2N0UbYAgU9UwLRj34jyabkMY1nbEhBJqg=;
        b=Kv64cX9fEbPkN8tXvmY8S5zYprxx0MyzGBPBM3aKAUHCxMYYmTJLOHj1EyGigERAts
         dGR9/tPJ5JlmK/hVp2O64nUObv/JWOJUnOmzC85Ot4nXenr4EUVuQNBDqR2mxUO6YWRF
         aNdDtZb9D1LGI8JYh73HWSLYogTjTMO0EMm5JcTjygzwwdZ4LuHO1vbxNYW0HarEsmhW
         vJlKayCRjHIIdCAawdnceVvQRDOQ3Shw+aTWwUOGwoQ3sNAGNtYrP+NL8uJ4CElIYbFX
         oa8vDgyyTEU38ujeYlg2f/sSiU7pbevS5nnCXf87+sJoK+PNQE+MJoPYtIm67r4IdvOj
         d2pw==
X-Forwarded-Encrypted: i=1; AL+hErFrE2ZO8Tva48w5oTX+fNYZZhrpPD8VpO9/rVuVoOgKPL4jkXlnDuP1YelBOGQt/dC87DQ0qwQYsA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFdZuoIBXKiLrwVXu0RwtT7lAv9CWwD0NWFd1Y1qBZKczdid9K
	v1kbIHo+ZO97hLyEmvyaE2KpQ7r7fDw/Tl02xBWjYRDgAAS5Z2dabUzT
X-Gm-Gg: AZFdTZcuQZ2heHNP8DPnGSknwySQ1jfxWSFnp9LOYBQz4DMox6UxMli3AKLiu5j+62D
	vW5BqzXgQZCx+LNduJCvUrvv7/q+30udFQBfZNhFr2LRpSm4rQBGiSSTc9qKbP1zHh0+uk6Cfrj
	JPcZCc1EP7EMNOMXTfsXZ6cBGbjEPtoVDuvZlEhKPyWYZGNhkp92nu73KExbs75UxZCodazdWLm
	X/xehnidNbcDSxiepgwUAaOUeB2IjGmdAs8vgfTtVbusPMbgKB+tJolkrRoaO1GsIp7xFlMa8Dp
	FFGN4YVDEGVcs8BTPcoD8i51SeJwWaQr/hKMnJGRe0Qcu9A3hpwWvuTsZw2u7AfEy/bJmvQ3c59
	+E4bdwfkZw5Hm6C1b06kOtFKYoX+mxo+A+yYT0DOZKeP9VkCzUy6hirtgOSSM9Cw+Di+ZTEdygV
	hMCv1lEn5SPvkPprHhAjefFFMBQZBefATkqr5Rvyq9NpqXy09aAollc9Ii0OKV6H48l6dPzKi6e
	dyDjjw0wyXseHaTcf4kNsKCpDTLWV7Wm/XxvX1kXK9QQgXBGLEsYTUvKCfpl/2SkH9sGgkHGrVL
	E0Vt5Q2g4N+K2DQyBWA5cjguLarLT0Vgc1ZQJaVJ/1G6YCEZizUNYGX9y/NO3hqzuudYv6E7K7a
	FA13S5tp8+le6xi/UbDfWILZK6pTk
X-Received: by 2002:a17:90a:51e2:b0:3b9:8f72:7f03 with SMTP id 98e67ed59e1d1-3b98f727f41mr1089140a91.56.1797597226565;
        Fri, 18 Dec 2026 04:33:46 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef9b5sm22184791a91.11.2026.12.18.04.33.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:33:46 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: zhidao su <soolaugust@gmail.com>,
	mingo@redhat.com,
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
	qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
Date: Fri, 18 Dec 2026 20:33:38 +0800
Message-ID: <20261218123337.1812695-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAKfTPtDTTvTr7Z=mesXO8fSYG1O-DHbEPTBNGw1o8qRCqT-ddg@mail.gmail.com>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-8-vincent.guittot@linaro.org> <20261217153818.762639-2-soolaugust@gmail.com> <CAKfTPtDTTvTr7Z=mesXO8fSYG1O-DHbEPTBNGw1o8qRCqT-ddg@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Comparison: comment claim ("idle core always > partially-busy core") vs enum ordering (ASYM_BUSY_FITS -6 < ASYM_IDLE_UCLAMP_MISFIT -5)
X-Evidence-File: /home/mi/ssd/codes/claude-workspace/analysis/patch07-comment-vs-enum-20261218.md
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 12:14:07PM +0100, Vincent Guittot wrote:
> For the core case, we have the following ordering:
> 1- Fully idle core that fully fits
> 2- Busy CPU that fully fits with other CPUs of the core idle, i. e.
> single CPU mode and no reduced compute capacity because of other CPUs
> runnig on the core
> 3- Fully idle core that doesn't fit uclamp
> 4- Fully idle core that doesn't fit at all

Agreed. Matches the enum: ASYM_BUSY_FITS is -6, ASYM_IDLE_UCLAMP_MISFIT
is -5, ASYM_IDLE_COMPLETE_MISFIT is -4.

> All idle thread cases come after all idle core cases including misfit
> cores which come after Busy CPUs with other CPUs of the core idle.

The comment in select_idle_capacity() still says the opposite:

	/* "This ensures that an idle core is always given priority over (partially) busy core." */

is_core_idle() only checks siblings, so a busy CPU with an idle
sibling gets preferred_core true: ASYM_BUSY_THREAD_FITS (-2) becomes -6
and outranks the misfit idle-core ranks at -5 and -4. Maybe the
comment should be updated to match?
