Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440859;
	b=4BBTbe9De+nKOc56y1tTNZO9FJWqJf5Z/DjZjDM35wyXrJv+F2VrL1aaGgtsUP8DM7ME
	 kV3DbdO2RuUymbU3Y46+HCVMcJi3kGAb63VF8JUMPUVvpjLg9Oye2F3zAVxJrWg7TObyp
	 3Igc/5/Z9oeZTx1LK4nk3GQ/oxh/gvHgZ4qKnaL/Cb9ITL5HgHvEAAxsKYR0ldzhw+QGr
	 7IKbg1QVluEyTqx6sGTQDk3VwJ/2tcRf/B9RqvT02nwNgoEtSnM2lfB+ZcOjFmah/xUcd
	 NxSQYD+F/+B/vngpSn5hQI2Qbj68flrNQT0p1wWdk5+w/lIXopDAHhl30ybrExIqJDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
	b=fdFDdaShqSa8JVmvNklD516dA0P29P/D3/YJ0YNrD/GGdOqayGzFONm91zPsMBiWwv/l
	 y4CfKja/IrIwagx6PNw53HxQk5KILDLJEgSt9z3Uv4Y+2cadz6aGumudSG/ChWRBn3N+o
	 ly8H9fayZmEmi6rgibymFbmi2vKf0knpONXlgnL7Rl+/N4Z5NSdx89pZgjYR/1/rtY8WP
	 PUpupeXGwssw2XMneuFUJ+gBOKRwnFEAVb2TqSB0GHkTI8/ChyOpmb9nosu91cS3FWOev
	 nTm4+/S0f/j/yD8Afq+rxurrJWY4yXyEWH7W9gZeaThzUdwI4PKwGAye04O8IkmF0gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOKIxuil;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A383606A31D
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 17:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A383606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOKIxuil
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3395820eec.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 09:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440858; x=1798045658; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
        b=MOKIxuil7PHS3RKuYj65xXyUr8evcJc+DW9C0innqtgUIOoBWzDNS4wFJn74AGJlNF
         orrNgDtU+GI3BOFkzYIjQW2HuCHbFmBlQc/CqF1C2zR7MlCJvGiidu1er5E6OBfomBYY
         ATDJm9DgekZnVc/QgiqC1g1DElzCdu0fAqs1lH26IaQoVUlqEpKzSemUt7S2s3SLblkb
         /uEFmqZJ4vl9wvkG2fd2zS9YN8r8SZd7sgTNF2WYIwJmBoQ1NNPxKiE3jfWLCCr3dQZW
         XgdY8kXbrK26pWdQjQ6rbmSJqYt/MG+8O2XZkXOy4gtCxsdFXl8xvjwH/wloKCS3qzv+
         TYBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440858; x=1798045658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
        b=ZYfPFI6RpnlhojYsVmynm4YYJJAMkyNkOBTBPOIrJ+jRXFCkv4e9A0X5YlIluoc/E4
         jpKF6/AiIuHAsoPF9gyxI8vzKsye+wBPtLx2jQKV/k86pOA9l928alUrW59e/Rv/Jmn8
         T1wz1d9nG2O1nwHrCBu6BGq6F0yg2PA+gsvp5JJN4P6D5Qe4FC2Ii0v0fXEwXkhfGciz
         elLWhQ5xF4WDKO6TP5F+msfk8eCh5K799b13yZ8WxcHSvkJCF3CAHcHmnONIgGYqhb4f
         Mp2sBeNyTtJGdmEWAQz8ZZZ4fJvxU1a8zfMD4Av9wnLWSoww7Dud8nZuviKNmc0Lc7bv
         RMng==
X-Forwarded-Encrypted: i=1; AL+hErG4ELfuXxKE+43CJiNsQcORrfP6jNEQ9bdeNgVUiTVY7nND65PjEVxl9g5qtvM/Fiz6YysczLo7jA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8Vb4WIrk44F1hBg75qDsHCLAw7I2nc36A2FW7dHabr2JgOcmU
	CSX4+3mm3fZnvEOEMKO6TbXQ2enDUFEc2JwavCQgkFBw2HeKBJSMf8Ej
X-Gm-Gg: AZFdTZcKPiN3DkygbYJoriK4CAQOwxwrY66PgLYI/mkJ/g9Dk5ERumGrNKRrXkZqgI3
	ur2SZKbD5UpXkH3f1om1ukvr0KBdI/eePUdynwpFaMGrG8JEL5RCpAdPc7hOTg0MI7IHfPFBffo
	JZc+Az8eyulG3PNAY2II1A9MCxG92mWXobuX+Wrm8LbyDmKuL0g4IHpt7MANra+VQk5afjsvpLV
	b4aJp3Kp02tp+0YvwQmQMQC0YFaHr9kNUA74kQXE1LoowGoihFCdoqYFaiBXAW+stYJ+aS/GMDz
	CLhM09DqZ+t9ApH2cPjZptn6E0Mo2lNBteYqGo76+RwaOd6umclaXETzPTF9cHIGUKSZTaYPjre
	4rBf2jHOoyV0T9ew3of5HAftXKDgAO7bXG7+ao3j1jkcpe7UI1sHYNDtfTGqevQOiHOeRKSCnrg
	/79j7x0Np9kmCHFnZytcQ6ZUOOq/BCSBkUZMQVC55SEX7iZiAIR/QOd4DQX/RfrJ6ZYIB/aOg+S
	vAIqIaZn47PiiyN+jN6w11PMWflMu44mYzFMWxkBt+aRNA63RH1/Iq92WSSFog0isn/p2npOHo6
	7V7ObqRT0Ejskd6fh2E67hL0LHtCOmhea+DSGv8IT8wsffk=
X-Received: by 2002:a05:7300:4350:b0:387:465a:8e77 with SMTP id 5a478bee46e88-38a542d72b3mr4312811eec.16.1797440858389;
        Wed, 16 Dec 2026 09:07:38 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14235554eec.10.2026.12.16.09.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:07:37 -0800 (PST)
Date: Thu, 17 Dec 2026 01:07:19 +0800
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
Subject: Re: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
Message-ID: <47hrezcwfcucnqbpn5vkvqmqt4tuyqodrpiiwyxjmelv7qrmje@bmzw6uq3fr44>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-4-duge1256@gmail.com>
 <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>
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
In-Reply-To: <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:59:09PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +		thermal: thermal@d4018000 {
> > +			compatible = "spacemit,k3-tsensor";
> > +			reg = <0x0 0xd4018000 0x0 0x100>;
> > +			interrupt-parent = <&saplic>;
> > +			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
> > +			clocks = <&syscon_apbc CLK_APBC_TSEN>,
> > +				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> > +			clock-names = "core", "bus";
> 
> Cosmetic: the binding lists "interrupts" after the clocks, whereas the
> dtsi places it before them. Aligning the property order would make
> review easier.

Thanks for spotting this. I've moved "interrupts" before "clocks"
in the binding, including the required list and the example, to
match k3.dtsi.

Best regards,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
