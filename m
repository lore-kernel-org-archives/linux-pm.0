Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397848;
	b=FRjtdOS8yAQNaRxHkmsxO1cz8XSbSzVFtQq/ENgAvXdcQd29Pg6SqPvJNPpq6V8WipK9
	 zGI4iOE/d5As8+gGAMVtkV9PrSjHIXeDIMvOXzaNa/+4JdWIK6DdJS7DK33WfvejmqZik
	 g/tijVSyl5GpzGeS5LAMgLPjRAq3qkrsOKqBCiwYcRumo2cc08usTf5vxNobCEoZ3ajfi
	 gXRuM1+WzzzSKhqzIaTPqRGeZ5PG3XUAw6oFg1KhXLRO/KZJPL/NTVPVU1fZIgGvMP4u2
	 3U9hO8wJgXgk+pN/1T7jUcp2xrIl6Lh1Q1q6A9BLQ9F1LPfgJzbUmps8UlPEjLppcmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=hn1yv1nKeR9VgDu7rUV0X9/Jsw+MyepJbeor/RsXvZw=;
	b=KjIK8U0NKN+wYoqj8zn1kBnGWheeQTyBcNYY/zWVUdl+0dwRsctXuyPZyleVb3OPQmWU
	 P0Ny8qPnf/ch8VmSbKiCzDDAemefgB31ros1sq5mbWF9TTiSp3SUvlasJpHA1CYqvWDV+
	 wzlMrcUHNWOpyY8sRO8K3irg3QCdLyZ/8Z7MZM630DuqqjiddE/tGdyaZHl/tKVpZfp79
	 oLd7O/4G1G5RLz/mZqVbMSHMHS0+TmdEzmlTkUUdB3f37+6xGfZ9CoDIQSG6+h9nPh9VD
	 2Eo37AK2LkH3TavyDoHvIHqcOxT4u65GXILVKH4JRdhZTAxVlPJ0HZOX41awQdcv1JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZTi0foF;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D63F606A321
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 05:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D63F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZTi0foF
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so825335b3a.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 21:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397847; x=1798002647; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hn1yv1nKeR9VgDu7rUV0X9/Jsw+MyepJbeor/RsXvZw=;
        b=eZTi0foFkU9XMPpuoua2VegXghfyawt9fDNLlSBLOHt+fch/BkMoHG2D9gSOOEbh/B
         hEt82H5umsGkLJsI62kVEHf8oHdIXwU3U7hSfeNC3vAviKmKr/sIXZ4LzCb0WQPn8ZFa
         ehjyifLhzZVB9gwhv3DbbLGgEMeIzk3cH2jFjjq03mCMADX2K+qAEyaXXPfHA/BkjMGa
         OjTkCH1/rJr9zx8pOjSfIhYe/dPbtnbjautAhlJy95EHYwBRjT1MJDO848pI2bR1vhSq
         t99spBOe5tDIUmhuhuv7fItnblIio09hFiJtLzYz0cmbCBzynjhKH3zQrs/CSaTrv1iV
         BSRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397847; x=1798002647;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hn1yv1nKeR9VgDu7rUV0X9/Jsw+MyepJbeor/RsXvZw=;
        b=yjp1im8Suua2KbCPsZS5EX/RPdrtfP8DVCkCEwtQjECRp4UzQOsL3L+o9N2CLW7Zyl
         HZHteTGauYYQqdVbIIMd3GhFaOnjZU9fWqKwjbx5qWVBOKHJMf8kM6PHmjqg9bDh29cQ
         ij6YRJFtGt2gawXg2A8S9Sh6no/c/KXId9LiPznbCw5gHoKp2w1ph0ODVZ/8l7LNeOJ9
         30B5WGQW1yafzDGkZSqgYOk3axtAtaLZg3fNifS65qJt55jwqys6ICQ4KlefFedRee0L
         yjAIG/x1OCppu+m/xH/WL4ZYHrntHOWiEUt6NuQw2atN3fYmUyVCDBr+UkjT3yH8OS2D
         3Kwg==
X-Forwarded-Encrypted: i=1; AL+hErFANIkuU2fW6XaONxvEJjosFAIxbs/JZQ4m/kgnOJPfl6tHrJg3hU+6D1TQHdoqkK6GPY+xJ2+kog==@vger.kernel.org
X-Gm-Message-State: AB4q+uENqgljZAam/qtaxojiSow5vKz5VvWX7oDCa8inPgOFF6v7canb
	2Dkd8ZL7JvAlTqDZNf1pF2R8hXpOE7ySmyPM29eTufn8YXWMK3iNIxWe
X-Gm-Gg: AZFdTZdHMErP7ABGFu1JON7/T48U2r5uQpV3qc6+7f3GTRFLdSv+kBOv8l+K0DWr20U
	P/pLSFFgYKsE7+fD4QpO8kNW7VyVc9n2Z6jygJeYi05ei8OqtbDAdvPNH4dJO0PSpA/aMFfpWH9
	aeDmizGFx5os3dNjUEqCZFkoMClg+YbK/2IIN64zCMSBhAzPylsK2ZEDcFFeuy8LRc6GSsrM5fv
	sV3ddKoWH//O8X19QbxbXL2cIpZwvGh05ylZxfBwnRlZLXCwFF4mryufErpAhC7vpJLWSKokOYN
	HDtifUmIwSDVXSGihK3xh6Uqr+Mmsu7i90GXO+b8+rDzOQNAbTcOgaIbDL7EIpSN6Pz41hNR/EZ
	U/3+yRgcFeMl4KUChdKM043K8jffueJZOGV12V1eiqeUDHmUubJeUiUiyT1BgDnQ7/i6OV7AFZA
	AaSmE6uVxIdLqQEtuEagSNvigkyDkJ3ekscAoyBJlLHQvwSgy5ijKyUq7S5/M7F3nqJ6CpQhhr7
	Jh7jQuIrLzWrCMKqBlVIRZQpdOtPcG2xBvKuZv7WafFkJpmeuOJF6kIWhybq3/yBI7He+qIbUuk
	2ANz6pQAmKKsSkOtvvmTTPQQhyOrs/evn+zCDiqCEz0MPJe/Xmwk
X-Received: by 2002:a17:90b:3b51:b0:3b9:4809:f4a6 with SMTP id 98e67ed59e1d1-3b94c958b6fmr853116a91.23.1797397847356;
        Tue, 15 Dec 2026 21:10:47 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c9f7sm3827989b3a.7.2026.12.15.21.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:10:47 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: Lukasz Luba <lukasz.luba@arm.com>, Vincent Guittot <vincent.guittot@linaro.org>
Cc: qyousef@layalina.io, christian.loehle@arm.com, sched-ext@lists.linux.dev, changwoo@igalia.com, void@manifault.com, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, kprateek.nayak@amd.com, vschneid@redhat.com, mgorman@suse.de, bsegall@google.com, rostedt@goodmis.org, arighi@nvidia.com, juri.lelli@redhat.com, peterz@infradead.org, rafael@kernel.org, mingo@redhat.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 18/20 v4] sched/fair: Rework feec() to use cost instead of spare capacity
Date: Wed, 16 Dec 2026 13:10:38 +0800
Message-Id: <179739783883.2580771.8066019999814166677@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <1e1f863e-2173-4098-9057-b3fe995d6b53@arm.com>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-19-vincent.guittot@linaro.org> <1e1f863e-2173-4098-9057-b3fe995d6b53@arm.com>

> I have spent time reviewing these changes in feec() and I found existing
> issue with the EM runtime modification and inconsistent data.
> There is a function em_perf_state_from_pd_all() which would allow
> you to take the EM ps table once and use it many times for your
> find_pd_cost() for the same PD. You will get the consistent EM data

The direction looks right, but your [PATCH 1/2] diff does not match v4
patch18/19: it modifies em_cpu_energy()/compute_energy(), while v4
patch19 removed em_cpu_energy() and patch18 moved the estimate into
find_pd_cost(). In the v4 tree, find_pd_cost() still does an
independent rcu_dereference_all(pd->em_table) per call, and
find_energy_efficient_cpu() calls it for the base energy and again for
each candidate, so the inconsistent-data window is still there.

If your patchset is meant as the foundation for v5, could you rebase it
to pass one table snapshot into find_pd_cost() (e.g. call
em_perf_state_from_pd_all() once per PD and pass it through), or point
out where v4 should take the same snapshot? Patch19's removal of
em_cpu_energy() will otherwise conflict with your patch1 unless v5
carries the rebased version. I might be missing a base assumption
here, though.
