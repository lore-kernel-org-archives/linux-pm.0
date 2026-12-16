Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440634;
	b=vRlDsLhkgDRvE3kZu1KRv4LykYOBs3PfASg77MGljPloM23DI6rjb4MIzDFQn4qDMehD
	 D926qvG3Ro5IL1ks5vUy5ruxVpzFvXuXEVhYQMHZidBYOapN4fp7TvVlPe6MZxKf/Squ6
	 LoD62VQbkSCSUMSKW6Nje/go7Epz7M8Ges1WEe/ZbcoVaedCVa7eRjlJfZIH081cji/uM
	 eZJCjyyClyd15o1mrBzSR5k6Og9fbiwsMJ5tn3/9vT1vQtsccPMPA8asQvD40eE9K9ENQ
	 W2JDA4UpOUur3PCpbFY+4UHEzzO41nm58s0IhXxOBP0KPpu3pMub9Zy/thj0FRr0Cnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
	b=i3ixq0MyvRvj0DySbwKqGfE5/apYdi2ZT64s3RFmj74T6Y0EHplYaAGTa/CArlbKIK19
	 aGhVmCv6mWlzyjw3kbQN3Vy76IhvIIWscJ1nA2LylOdXxDgIiJ+XGHf/xfxF3CDzNZ15V
	 PVYfr5ERiV2EtqJi47QRlPwFQmwjZe8/TmlF9uSZSKXiFSrqCxn/aMZe5ZSja+n6UVZ07
	 fL6v72DCEg/WiVyeV4QuD73ZmC0iGU6PokyCq/Vz1fVpK68DNOuyyJDQUPuit+7lOya0c
	 9NT4sXh/I4T4ld4bpXztqa2hBIbEvsV4UWw15v14YaD+wgCEAY8CU1cYAw40jNq1dcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5Yy9w5V;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E24606A320
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 17:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E24606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5Yy9w5V
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f53bb01f69so1536595ad.0
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 09:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440633; x=1798045433; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
        b=f5Yy9w5VidrmOipdcN0K8dIroq/YSGjlZgic7TORkaeNySjXBf5ckffJ607x4GUhzo
         Jt9ob2DuQ2U1FGSf4Jh/7/NsFEju1VjijcTyDgrOVPlHFdu9qo3UaLwKXzUADDkVSg/p
         ITD3cfONsDb0TrmQyFAJeDqo3fUAhZ1rxIkZDo/HqECOP3zqaRn6wR5fI8f+Y+aA4kSB
         1W6Y/fGm0Itunk+AQ31Ye4EcJuNG8oq2FmJaBZyplaPK6o8XDgq3rdX2pC4yUDHgoTZP
         b+enz6AEyUn4VmFQ6OETAyiSvk6nhCjlL1cHNJGqESCjx0mOuXIMGnffCRl6XfQAX0NR
         w9kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440633; x=1798045433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
        b=L9X0tKjQL7hM8r1s4M84/b2ujgx12uNTtHmaUny7HUCgPCux2vi/pQo/bT4jKoEGPD
         /f0zzmFRU8OaCS41w8fFjOf7h1mwlI5tq4vMq+45+vyX7SsvZqwGeU/ynbOMTvSphhA9
         iDdLCb5DNH/g6KLhFOezhXY2Dcp0pdFUpTiy/erTFxenmNfQtr96JFyN9p2p6WB+OyVG
         gH6/QYA6bG1hmJk1Nio96gmty8oUkk8YLyFsqgp+4fo2v20gRwof0cfkXnCzLFvwyNOC
         CRyBbCtWAwLzPWU2b8Z3Nc96pphxIXFIsPWwGLr7VQ1RT1/NhrSJqynUWYopnBN5RlP/
         3+NQ==
X-Forwarded-Encrypted: i=1; AL+hErHr5+uGXg0+BpbH2JeqD2tDaCJZanogKbSi7mk4eYrGoCmaw89If8w1tHXipnPqgSq6KpxUhZCZJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBIObzJYBS1RdfW3M+hvPGGzlZtd8sDl7mYQK6K9NWCHQx6XbS
	clSMGxZZ04zbqKQr2DVRx1ZSdF/xveBXBvmZtRddiu8P5mjzJPKgv8+Z
X-Gm-Gg: AZFdTZcqOnmrn5c6sJ0qA7wgrN3/jghT82PQSMyi2nE7s+mHBHpax0JX1rjIE8oXjUa
	oUo3lqAWz14eBZBBSyQrzt3RlBRFTqK2hR45WmgBAuJitaGItS18snW3GNrKwkP5buvKeyRW7i1
	3fiszOB5wJLfj8+MrD+lx/Ru37Jpux/kOHYpUX9a4clM83Shlr9cfTrdJsgOBXkPkxux4HGlr/d
	ocKMHSqkBmfeZ8cjoo8POQ93Pky1WDS8/WbjjEVFex4vREomFT4I/i5DaQmdXpU7EdhGQK4tcwO
	EIgaBYGytZtP3UHunKpYxqfZkltiVWmROwK4E9MCkWakNmJy9DbK2TRkiaXgGUGM4n2DT3fHet6
	4l2ZkXaE3xvO8d87B4FsNr3quQMUBO8D7D6wPYhNJdImvzoN0EQ5K3USX/QnL1W52BCJmR9bQ1o
	mpUrzaH1oH61+7sJrt0GThAsVdYIJvJAgoJplxYHoCGQVq1BhNfq1KdVFXw45K6GGpm2iXx1h3J
	HDaJv8ZuRmhH0mR6tyarLSLLwinrKcDyEre4XKVwQ4akyye+fnFp72isGDH4bEay3S39AgXb3sE
	Uu/le+DoA84e0r4wJxtE73z2mfa8FHxW35WHITKrrFUX5Zc=
X-Received: by 2002:a17:903:3203:b0:2f0:2ff0:12c6 with SMTP id d9443c01a7336-2f51f635f32mr27885945ad.33.1797440633456;
        Wed, 16 Dec 2026 09:03:53 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf9fafsm51033545ad.70.2026.12.16.09.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:03:52 -0800 (PST)
Date: Thu, 17 Dec 2026 01:03:41 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
Message-ID: <efkrvkxggvernkvvmhn4ussj6iju55kgygxvnsp6ss24m77pah@4zwyxhhcsk75>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
 <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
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
In-Reply-To: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:55:45PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> > +{
> > +	u32 val;
> > +
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
> 
> Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
> glance, as it reads like enabling all 32 interrupt sources rather than
> masking them.
> 
> Could you clarify the intended behaviour of this register, or perhaps
> add a brief comment explaining its polarity? If the hardware behaviour
> is not fully confirmed yet, it might also be worth checking alongside
> CFG bits 25/26 with SpacemiT.

The intent is to mask all TSEN interrupts while polling. The
downstream driver also writes 0xffffffff to INT_ENB [1].

I've asked SpacemiT about the polarity and am waiting for a reply.

Troy, could you or someone else at SpacemiT confirm on this thread
whether writing a 1 masks the corresponding interrupt?

[1] https://github.com/spacemit-com/linux-6.18/blob/7d17e358c660f1046eb1f27f26eea33955813afd/drivers/thermal/k3-thermal.c#L46-L48

Thanks,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
