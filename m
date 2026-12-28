Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440660;
	b=CSJuQGdUKXZ2o8YFa8eOjK9aSHiS6BjKkvntsK+ciuOde9WYWhFhwsD9xTstxG2zTls1
	 1m2nq/D1ujUJGDegA4IMAzn/+uTPopyqsTNCKdVDgJtStDtM4DyXVEMTstk101Wj6cGIN
	 voIr6Qa1uL1LD8Z8TEUgRKLPwcWg0igOqDEWP3QorL6BAzX1IK4OU3LwBkGCdGW+tehbM
	 O5KfVc6GY1uQH9GFn6hr2JyfuV9HN+svQptWQ++CE87WeTOZztacbYhbkdLyb1Fpjliyc
	 PHcvaFJIqWwZGzscKQoKKGmIqMTSOp4r0kuT0X+SkiqlwE31zYwSagtCNjUfND+JFIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GR7DYffMDPgN/OdeJog1hDVnuwyCEZmqGO7edYtnCJ4=;
	b=kE2are07gwbK8ZZguwtMSxfnrsNlDrNPFjoFW/ld0oqmlxn554mt1fYfYyCS3zdfmejV
	 52okXgPxAsPL7+7yZWOBFcB2MeMR5gRzMI1cXDcQZGd/RCtHHcCg52eYs4tqP51zlmsNW
	 4+wIGl1pGKJHhJ+JzkEhtKjINyvSsNWC6hnekl9J1QWn61vCKs7X658qm8Vi90IQM7rsn
	 gQiyLVdj2YtZoEVD+dsMfmuR1t8EDgKB5GOBsZCk1QuiFeEl5JTzg7CUT1sNHjlk3PjtT
	 LSQo9jQ7RG9lDMPmuMSZCraO8hpdcIzG2OBtYgSmYHQmuosz2J2kcK2PdP2er/tQBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ABY2ledw;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E43606A682
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 06:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E43606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ABY2ledw
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f77259413aso25642245ad.0
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 22:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798440659; x=1799045459; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GR7DYffMDPgN/OdeJog1hDVnuwyCEZmqGO7edYtnCJ4=;
        b=ABY2ledwNbDWuldXf/S+VkqXV4tiBUSj6RMh+Sd1pf6BX8+73kkJEjDMqMWfjWxTZu
         9efALwr2OtlPSHZqgBOkSa4hyK88Kdvsw32f8gcMDpkY19QQLBUtbJ51kE13VefD80Ec
         RB5ba8yNowzDDKQqYwgGS5WIPzYEkIP67/RP0PyFue+dZPxr2dByO2iAYns5FmpjcOpQ
         DbtVJ2mma6t+8TtU4ByYBrweQC7dU0qj24t9TCdavnVu1wquks/1UWNF2j7jJWD9rO/g
         5Sghx9HBH+jhum/sRRuhe3gPKGSD+ojl7NyUBj2PT5rKnEOO896ePSrYBzyxp/4ItrgR
         goRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440659; x=1799045459;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GR7DYffMDPgN/OdeJog1hDVnuwyCEZmqGO7edYtnCJ4=;
        b=Wdxb54jTB7l2Cy3+V3ZeR4jCfEJgslEhE7n5/uEgGyJtKCN8CJ2VhYcWtZtwINVIoR
         h8KEiSok/3T/abo+MTsvxQFRkIxpoFjkr7NAovdWWIHA+7lhodj36nvSkSmVrpKAsuhg
         ItkE+htRk3fpDT3m9bIFn+zRvJHMWwlE0apdnbYOKZun2d0KFT4RRgBO/G5U2+BP3cqI
         sqVX9fUTFRNjnOzLDtJGDAIlRwj8L/kMPTdD6RvYtYWR4TnTwSoFgnUrLl13LtsNLp92
         4/sos2Wc/l02mIzXgpPDQ/GsRfPNy9Jnvd5WxZtb2pdlTwRSPEB9p6LCUPfWY/ZI5IHp
         pG5Q==
X-Forwarded-Encrypted: i=1; AL+hErEG/09G5vaBzIIjTUpri7FLTt6mQzMzvnXgI+MZFh4C6weBVZV7iukPVXJvRMe9hhftgip7514dhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkVuWGLV2QAUF0WSpqfhGkb6faZmLdyWWh8QTnjQFWMwH33XJh
	+1gn+8/2D/djMsGcK0TJoxtL5hxm5opRSqRPSFr+zhnOs2wwe7QGRm2s2yOuPnG1wkw=
X-Gm-Gg: AZFdTZdF6d+yJ+NQZvWgtY+WNNtMSP/rQTHLHbRcmWJKR5VDRDMGYeYUFzjWAmJnqL9
	DRLePIDb/Rc/odjWwy2MQaO9+JnVIF4fGP1jaujMgGlbEniWkMWNlem/4zgQtFx9cZNz5x/FYuS
	UMkNmSLu/Y2R75410j1NczkyguR7H1pKpwjxUsVyGQ0jOL0x5bZgzAiu74FP+huxhh3YDkd9GFK
	3e6tlC3QyW6+D0UXfA9zm7sv9TLGPcpS1ThMKggLNB8ab9ckp29EtdEz6pCgDF53MbGXytSoQaH
	Cei7pF7fvbfADS5XBbJvgOIVQfPYWRreh521CbZ89LgFeZbkTFgC98MLAboOn5pWauRbX+g1Y1a
	I+dZ3FLCj+WeEC7TvPvq2yVbaQyqbNXYoOKvmYYlqcOshD+wB/9h0pn0SuhO7C4K2PIDCrw/Zzq
	NXa/ZIT/dFZybhzqBHvKmxWxAICNeGH/Y5wfebuIHJy/1KZgV1VUx05hgzmJnKOzpQrKyTxGEkA
	0QxUZOO5VEKCebAmb/WEfmDN3G9+QMPNTM0xjNIE3WnsM4TKGU12Rhe5Ey/Vakj0hT917J8m0pO
	/DoUc8fYTS68ZNCTH9QXRveBT04wSRaJdkqrD4O0g7SXhrgoLA0=
X-Received: by 2002:a17:903:3d10:b0:2e9:5829:9b48 with SMTP id d9443c01a7336-2f7722fccf3mr162267665ad.20.1798440659178;
        Sun, 27 Dec 2026 22:50:59 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7fcc0bb6esm35499335ad.4.2026.12.27.22.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:50:58 -0800 (PST)
Date: Mon, 28 Dec 2026 12:20:55 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jie Zhan <zhanjie9@hisilicon.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Lifeng Zheng <zhenglifeng1@huawei.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
	Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
	Christian Loehle <christian.loehle@arm.com>
Subject: Re: [PATCH v6 0/3] sched/cpufreq: fix schedutil's boost frequency
 handling
Message-ID: <azIGzyfdtjXxbIgA@vireshk-B250M-D3H>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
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
In-Reply-To: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>

On 24-12-26, 14:33, Ananthu C V wrote:
> Ananthu C V (3):
>       cpufreq: fix policy max not returning to non-boost freq on boost disable

Please send this separately going forward, so Rafael can pick this one
right away. Bug fixes should be sent separately.

-- 
viresh
