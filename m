Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493823;
	b=RNwqy7eLSuycKK0CIIPAqXmvZXemmU+Rjg1hrdVG3vt5akk9pZEtLrlUa3IZpYw8F7r7
	 A3jui4JilqNoxqyzJCGb/i1NpDj4EPxX3+zj3lftnzoWwsv5tv9vuhApMs3TidmKjnh2U
	 tfcDB4Ufo81NmiKO689+S1CmSzyZ+YF7zydLvPYKgM5nbVtx3aOsAveu8LfjItdM7Y63Z
	 XESvzs0lHn8TSIZo/MqvvnjvQebnhjhEuo0MOreH1P7V1qG43NMke1BG9vRi9hR+uANw1
	 o8gq9TEJhtlS+QIfWPMnBY19b94IBPdwUMcE9VRG5D814bQScZZi2nWjnZaVeCJ3UZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=j88P8owqtar/7U5FQLGehQv4E8Elg37gT//3xnpAXWQ=;
	b=EdxyYWj1s97DInHlA5zL25eZyI8gYzRCeTvvcNPdnNfp+wUQLET5Cc4LLuCv/usJV0Wy
	 2RqEpQSX07emv5V12u5FJK4bBBuXTzEcirsYRdeiYef51PoojkAULRnKXL9M8UdIz5Ea8
	 GK/20x+A2PEweVJOtcHLFmWLP0Ndrbn94PyXKsLFYyEgNvp+U9YuVMlkQrJ27Zoe/gMaf
	 Vsc/4ahq1LMM3S0EVb8/1Do6MtkBm25NodihomnyUFh1KQJCG4N24NSMuaavAcOCMeRYq
	 zVPCb49i/Bx8NxOdbp6ZWGU9HJ9PfODvB6/A11dcCw0jSQjTLAfqRr4FBmceFzVS+5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qaHnl571;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCFD606A329
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 07:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DCFD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qaHnl571
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so276369a91.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 23:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797493822; x=1798098622; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j88P8owqtar/7U5FQLGehQv4E8Elg37gT//3xnpAXWQ=;
        b=qaHnl5714H8jVgswTvFQwifYSkgW0gVGm/AECo3Sp+j6Okb8a7x10Sok0/FcCZ09Qs
         wonH20awA3AMgHhjPsRWmgk4AB8puymdaIiPleWWxBwUcwCkKF9+TdRF7OEQSAK4X7MT
         Ud3f+RpSZeO1aPWO+rPTgsROufaA2znScQH71Bb85PIdC9s2vHzRAnF0kjCxtMeS3KqJ
         /gH9BC51KXV37/U6c8HkLgeYDfSwng9YaWGGXNc4lHvEPnDxhUUknN4YC+qLtZIQnohR
         ROby5nuGuRCxicTmjRR8TrBgzzS9CQd8YazdUhlqRKcts2XVS6P+eAN9g9d+EI4sZWPI
         9pwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493822; x=1798098622;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j88P8owqtar/7U5FQLGehQv4E8Elg37gT//3xnpAXWQ=;
        b=p9aeU9NNK/KZHEJF0STZ9QpScylH/BQbcItWoYeXxySqzndahcSfZSuiKXBPGGCGlA
         gwACQcAr5s0ffdk9x4pVQkBAdD6abR/3v8WdgmjQeCPqN3Ijhe/skc8pnyvZUBkRxQWd
         2Qx4yE2B23XOXM5wgNAPAucksSi5lDdfNhAgG28eqblzz67vn8Bw2SHgytfG/hKFQPqk
         Rkvhq7uF6uoFrRO4Nxf3+ylPDYJtXiVIwn02xVS+3vg8tpKG/jZdTcHPwsrv26WT2cI1
         IKGUSBM6U5KPOUTEvvxmPQWOhyzIlK0E5Ryt3k5B0o8twQLa8fYsS1jfez/XKS2Tm0Wn
         u0WA==
X-Forwarded-Encrypted: i=1; AL+hErHRMwGD4fJw1Ku/426RWEht+lRWdFrpGZS/Ot8gSFi2zmK7oeJgs2ANrEET3GrBC43tnm95zn8uDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFiGAlDwmSIbKJgBuZqT+Pn4OKENx/g2u+nwz5pxjjz5JMUTIsC
	xYilYmQJF1pm9YjbPeGyljT8KfzILps+Z4FBPdcV6tHo9WYnITRVWKgf4WqTA9hSCQo=
X-Gm-Gg: AZFdTZdGkhnvlEI/8t6ql05+jfw/CMZenEnVmPkPE3O8w+b2/26kV9QalVz/EA74Awp
	ElFuhtrPPYcp+Ro1/uIQ0HDSVl/BmqkDwRTAIvYJXpNWI4wmg6DyzNumzZo+qiIGuktNNlAZ6i3
	sySgzFHNb/1HpB2eth3laRtM2nSRBk3zgFVUN2XVlLZMoHtMy1pnCt2/2hDB25kg1oBlBhYWI9Q
	c/6a6BZ7vks/fvs+B4wdlgmg8mpmwHumMzTcQX2X2DQtEvMfWQvoH20hLXHSbGvtUbSw2p7kiAh
	hIWdE7Js8059LPgpZ3D8WtKu/fz0Og8bwMV1GMkgbOstdDwE2e4MMoLpRu+LQS6/ZmPO08tS/1V
	u8CATsjdimvVsUEU5BYc8CoJjn+iqcflb/nPPIgWYTa9mza9yO3Ty3nNWkHVevtcmNX1qaiue5G
	7+PuLKK6NfjqD35huSy+NelKqy+4T8iYfFdt7DLaiKOjJBx+8IHujvNuV4Due15hnInIQ6UHoix
	ovuxOjgAoWlN/i2T26tyJ65bgAg289dpCdAIzyQrCzz2GR68Ziz3BP9oIZhj0s7ZIn280Ew+69Y
	v71JYwshF3uW5vfaecIqMOGnUghvSjmOY8NYeQTARm2AlhMWG6s=
X-Received: by 2002:a17:90b:3e8a:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b97000705dmr541120a91.14.1797493822211;
        Wed, 16 Dec 2026 23:50:22 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aee70ebsm5137648a91.3.2026.12.16.23.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:50:21 -0800 (PST)
Date: Thu, 17 Dec 2026 13:20:19 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Shuwei Wu <shuwei.wu@mailbox.org>,
	Natanael Copa <ncopa@alpinelinux.org>
Cc: Yixun Lan <dlan@kernel.org>, Viresh Kumar <vireshk@kernel.org>,
	Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-pm@vger.kernel.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
Message-ID: <ayOUO7Av8-yH8Iog@vireshk-B250M-D3H>
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
 <20261215221310-GKD253862@kernel.org>
 <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>

+Natanael,

On 16-12-26, 12:08, Shuwei Wu wrote:
> Hi Yixun,
> 
> Thanks for the feedback.
> 
> On Wed Dec 16, 2026 at 6:13 AM CST, Yixun Lan wrote:
> > Hi Shuwei,
> >
> > On 20:24 Tue 15 Dec     , Shuwei Wu wrote:
> >> Add a sync_initial_opp flag for platforms where multiple policies
> >
> > I'm just wondering if introducing the flag is really necessary?
> 
> As Viresh suggested earlier [1], I use the flag simply limited the
> change to K1, the only platform where multiple policies share
> a regulator.
> 
> [1] https://lore.kernel.org/spacemit/20261205195637.GA35858@air/T/#t

I was expecting Natanael to come up with a solution this problem as a
V2 of his earlier patch. Do both of you work for the same organization
? Natanael, are you also looking to send a proposal for this or want
Shuwei to go ahead instead ?

-- 
viresh
