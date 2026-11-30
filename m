Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056267;
	b=QWxbkkEm06VEM8Dr5bSpOs7OIE69uy/tAwVMw2n7PGTa6k8DXGKKIElQwwx5E/8qKTLs
	 XaYc7QZFR6G7ANT8V/95ngmJUzIkg825JOEUW/aw+b+DEjTommG85pLQbxpmNO7sTgHfK
	 RJs/FjvdOC42fTFhsyIOkr3nR54sswbGhq0vh4ckyx9Rus0TdwiWIZ0ELfotoz4Jv6wEx
	 wkpRjm+WnS8oJfIMQS8EM6WUJIP/xUOXs1bvWImPbQcMfaZwYtGxaGnZuyytZnRsBMYPj
	 H59WZY2zuQ8SDGjkkzhN73dDp7CQmsWchSnmB/Xuyluz3DtfMfu/GTrppia+k19cmTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FhSlRCOGus4Q21B0hzIsfpkO88jfrRqvD3RWW4TgwEI=;
	b=Lj7ZGOu+sshT9xnvjywEAK4UUhnQGHXQp3w8VNIan12jzed0nacwWEdpFS4dt3YA0Wt4
	 kjSYZuKV5oW4CNtgrEuIZ4Idg9sZyoSFwZGtSGsSuBOvbLZn2PAjNnWBu32x1lqAEijpl
	 gprFkO6tYpdLwY6KYZwbEwdoGIIeO8kAyKNCmk22fiZsEOe/BvAR5xBmzs2BdUg97IrJI
	 cnT826xEjF+v2CS7Wz3y0JT5NoX3HHmYgFJzKVD/96JBl2xBa7HTBypRwJfZPno46zbBC
	 u66K7nbHODvJbSWiIvfV25MBuNyd/ye4kqhvjmbma35LLG1xcbbVOv/ltSh5i0Wy7Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gQ2mKcp4;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4EA606A327
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 16:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gQ2mKcp4
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso96214285e9.3
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 08:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796056266; x=1796661066; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FhSlRCOGus4Q21B0hzIsfpkO88jfrRqvD3RWW4TgwEI=;
        b=gQ2mKcp4DYHKEDLrjptwCqe89LlS3VsejvKFnLPv34LHAT0EUaDm7048rDihyv7x/2
         Sh8iPRICFFPiIwcdYP/QwhAynOEmr8MwdSfF5M6s3JT3MWtOfdAUr9tditv+KzWV5Tqj
         Un+1hS9eELjzuUvbT6Onzunb6YyOsXqP2X6oJlbynO0EE2z0BXt9PE+bQLrZ3chMCPvP
         Bai6MQASrbL+kG6yICZxsouzKzmmUf6fvoH8reHRND519wBWFIHXuT/1rSydigZEhJxW
         vZVj8sxwUt88eBcjB2IlMu4mBRYEH3DDdV0zqgCCSs++nj9CMwyp2Wtz/YGuGHCv5zQZ
         N5fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056266; x=1796661066;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhSlRCOGus4Q21B0hzIsfpkO88jfrRqvD3RWW4TgwEI=;
        b=WB13DJzy7JGPdZxs1OD0pjSMvjGFY1yx3alcrQKLyi8zsIt6Nuj5EvZqeOx6cdGoEm
         D+LehUP4CJQ2+F6d5c712Lygi2uXOareyh8CvSZIfypqKP9N4L4C6fjyUAxtFLGPyvAx
         s8X230gQGgRNOXy1BvMIstmDDtTjx9f4iV1tamLleoykuvhYdshnVRRLMEKc8VPUQgmB
         +ZYjQXfeTunR8OqVwuNh4Ch72GK8680yMLNk81Ylphjr2J+L9MfT9LUD5FoETJrcaX6I
         /DYafYbdJrfjqLQs5V8ByQlbKUMlbA32PG/Lxt5bom6Q9Nxs1546QojI4Co+3UotRkXw
         4OWQ==
X-Forwarded-Encrypted: i=1; AL+hErE0fHKzAhuEQ3h+NHxYIxZv0rvDRXvBs8FHoPtOAG2Ar3CJn7i0NtEnPrN54g19jmXIjjwHRI6U0Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8KKxj48exyY+yITJiYCoKafW9t01qmpHU85xpA/fXXxERaDvDk
	Q5rfnLPqn0zU6wPv45d/jVMDJiWGz1B07lwc8VLXwBwtZy0w24sP0hy1m7OX1Ijk5A==
X-Gm-Gg: AZFdTZdEVgneWunoa04FDO0wWh+yAPfFKOpMYipvqK+jKsC8wmBa7clqojiO5HJwitC
	RX4+Nv+3e00e3m1YHajSWe0Uz5JBnjO9flsHdMWvDxrsxP70iVmKX+SHZHwJu4GQSBm5utmGxxs
	au8v4NEaFGNK8KT9gxlDEGHmyEoS2b/SdLM5YeICv6Er1OwK5a32EeHUS7/NHsUG+LQI0qx1Bpj
	b4gHXuGtOYkdTMehzATqOdR+zC29KYnmcqAWmdHVptoG+2XMvl6vh2/jZugLVB2eD+rpjHoO1c+
	Ito3V0fDY4mHRyMsoyMRbI6d9rqQUR61YKUyGx8NNgE3xuuWcqj/sh64bs1KDQA1wAj2A2ovsWh
	m0zkCqTWCSR/ETvMVorgxOxAPN8O2ZNAc3kDbtdQb5SG6DH32QD7HBsvZnaB42dsng45b/1OCCm
	7pkSJMUwPtlm4EOBe0w6GvofB1RWxy1Bq1ClkgUngrHHuhiB6V0oIj6lROk4avx5MIR74sTk9s3
	Ee7WpBG4JwVjuvgeHLqwr4tVTPLNI9ULGqBiI+BqYLQPCt87j/weCMXZGBWtv63X+Q06ZkIhBJ+
	OUt0hLNi7SJtBFnicbQujvG9Ahz3hDQaUVFvXjt8BxzX3QDoWaPLlabJGBWYqk5qcOMPxEeImcG
	I4qu1J/J36XOMjfyIFQ66Vg==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bb8880f621mr747388925e9.17.1796056265113;
        Mon, 30 Nov 2026 08:31:05 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm631028485e9.2.2026.11.30.08.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:31:04 -0800 (PST)
Date: Mon, 30 Nov 2026 16:31:00 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: catalin.marinas@arm.com, will@kernel.org, rafael@kernel.org,
	mark.rutland@arm.com, lenb@kernel.org, pavel@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, thierry.reding@kernel.org
Subject: Re: [PATCH v1 1/4] PM: hibernate: Add arch specific hooks for
 hibernate_map/unmap_page
Message-ID: <aw2kxK1sy1uoO2HS@google.com>
References: <20260918131656.3710047-1-vdonnefort@google.com>
 <20260918131656.3710047-2-vdonnefort@google.com>
 <arIYNzM7kiKlr21r@kernel.org>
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
In-Reply-To: <arIYNzM7kiKlr21r@kernel.org>

On Tue, Sep 22, 2026 at 08:55:03AM +0300, Mike Rapoport wrote:
> Hi Vincent,
> 
> On Fri, Sep 18, 2026 at 02:16:53PM +0100, Vincent Donnefort wrote:
> > hibernate_map_page() is called from an atomic context. This is
> > problematic for Arm BBML3 systems where the linear map may contain
> > blocks and is allowed to split as splitting is a sleepable operation.
> > 
> > Add arch hook so arm64 can define its own implementation without relying
> > on the direct map.
> 
> I posted patches that remove set_direct_map usage from hibernation:
> 
> https://lore.kernel.org/all/20260917-hibernation-v1-0-7f7dfae3dbe0@kernel.org
>  
> So I really hope this patch won't be needed :)

I see this was queued. So I will drop the first two commits of this series.

-- 
Vincent

[...]
