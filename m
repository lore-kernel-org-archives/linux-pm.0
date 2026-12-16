Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440500;
	b=ejoSQmgmjhu7fhJRdX4ezblXLK7MhWsn3VpLkKpHtaAPL09/tnJJrbjhpUZeSQ+ycDRX
	 opWW+RT1Eursn3nWa7Xp9AGFt70gOXSKdZEkjNmi26m/hFzMGFSa1+92l7G7T+dgaLtXl
	 WXpYxLpCH4YLIO8itkj7VzQFBrf3cuFcaFxfSLvUazmTWQ4SI9H24SI0CwEQtuzOLLjiz
	 6tbka2Babd4Kb4lLg812gk6/8wNYmyA/Qs/X2rOv6KuQucokYNaX66VMbMztUTlAR+8cO
	 +Lky3OvgCrX0qY6lQECfBjTLdfSRCEsS2oeLvFXOR6SqVwdRNpNta23DG12XWqlESrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
	b=5WDEMYOBKFSJaDzJ/mWo+idxEPz67WPnQ17kJ9fCknFnXmfaugs4FFNGhx+bx3Wdbi1z
	 PDKaqkC/xF9CIdDGcDcrwuZoS3dEAA6Kp6xyghTLDkM1/MyN5dYZKbchRsDJubd9xUb8j
	 BCdcg8ylw6rEDmjKq7Abn0qfa4rqvYDnHtGdEbXyByy8J5L1PjJV+BTOXCzs7jy/qBIBM
	 fz51GtIdSMcVi2U+hlhEC/ubZWaTiO7rwHHq2GbbOtYRRc3mCXJSTbqVWW2llTOjLN1qI
	 jIRejRULqxyaoatprPEFwle7SOz9NZ1RIjMIv3mb+HjaJX74YLzO862BcVq4q/dyr/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZvl1z8k;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31AC606A337
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 17:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31AC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZvl1z8k
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1228271b3a.3
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 09:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440499; x=1798045299; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
        b=JZvl1z8kW2V2bOD4se95DIgiX7PtCEaE2ShKg/PNFQY7EzKCavvtvrRolwE6uqEDIs
         3ekD0ono+4sS6TdHvca3jj7ztHb31puWFM5xrc75Vz3kcQQtjysmhvjn5JDFUBlhcaTL
         XIc8yY7PBLBJSxv1hYPybNNDlDlT5QY3LOLF61HoV6ey2EWC/YPZ6aLnLVQuLqIwWkQ4
         8/FiE1ozbvRMkdnW0YR/743amhe0P1hD/Sl74pQFo/Wu+L7QRgGWQifpvSt0yKTIMggU
         ZDyf8uTIKQvHwpxkalqd1iLleH3W+8GHzxhLnPGg+oN5tTf4uu300yLvljo43cagMdOW
         xKSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440499; x=1798045299;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
        b=H61uDsjxWhLZgCBWwqajJO8OBnG8Rg8G7WcV1z2pjyg6fKKfkQq1SB0RBVMlGkzJp+
         cr4CSUoHsmK+7n7zaMnSy5rhEnVMxVnzoqFPyw5iboXvBp+QnYJREn7bvqBfqVFh/MNF
         IKxQr4ZLxNXlSE1VqBz8y7OTjwcuQLeWRcjZ7Piq6bdY5KltrpbwWAgSNM1KkNv2cZWM
         VS7NNwtXYh/b/+YcAPZhvy4sFC/r1JT5p7YzyxREbU9RWHSOXY3Zw2gzkFkLdWGQJT7q
         fvhrITXX4z8TsbffVPD4G4ql3Gu8p2mCMfl3NIaIligoe6paT6O4nhugpIeGqdw+3ZDg
         8iXQ==
X-Forwarded-Encrypted: i=1; AL+hErG131hizHd+Ug8OEQRDnsxXc+ZUMaNrE2y72u4flZWcDjgsOoyEjWNfsnBR6Lv1eP4dUUxhnvzTQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7T9ZoGgVYkPTSh4Xc8G2JXSQLeluvOELyFry6WImSqmbclzCi
	T+wZ2ARYcwdFwll3B+dHGipdLcAbmN6v9uMDQle3oOLRqFzmfh8/e/Dn
X-Gm-Gg: AZFdTZec0sDXUxa84u6lT0bhfxQqCZ9SIUiJE+DAUZfoeb9sCvOhCWiWKV9dzcYtHnh
	xIEL+cvVgGM/PhAsI8pyYEWDbELrnKYBsVAp5mJ6m84dM14dZQHjdKCTBJPUlh/MJ7p6DRZXb3A
	YtnJBOo2kdK/kqUpssqfH3+WaWLdsrUZqN9+SYrua/Ctus5JCOIiOLHnygynfpGzDCeaLpapodt
	94O8Xr79R4svJhsL5fK833U4++YxM6wHkEWW7jNryZHqApUfNsGfH3Zktnz1pR9/f0sraIJ9Uih
	CRGlc+zKDTxuMBTtKdXu9jS6du5DTfFykgeM4lICAaOF2d2YlbSjdt5/E+9p6kzuBxvSLBiVLCh
	07L0CJd2cO/mLDpJl+OJlta7UMEwcyXQ8ILlasjB4DqCW7vWmOk7oD1QiD2HN+UZEIxA70Y4DS0
	HYzd2lw+GlsYlinvgCd50tfDiZC3JlTyH98VxtZNfC7i6gJPqmALhvflCOJiaI9xgtdM20HNvsE
	QbC6B6hlMHgUuO8EtGnYgXY/nEpv65TVgDF8w9TUHrJS55dxM4tRRaF98WOl0jQyQRpBJzkcjPK
	usBNoOugI67pnpE+blYvV50a4CHz8T5Bv9IWE4k3IQWVCCw=
X-Received: by 2002:a17:90b:2252:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b94c958c4cmr2430184a91.15.1797440497489;
        Wed, 16 Dec 2026 09:01:37 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm11263364a91.14.2026.12.16.09.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:01:37 -0800 (PST)
Date: Thu, 17 Dec 2026 01:01:17 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, me@ziyao.cc, 
	linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, lukasz.luba@arm.com, 
	dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, 
	conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, 
	linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, 
	linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, 
	troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
Subject: Re: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3
 temperature sensor
Message-ID: <7ingpfz6ervv3feiyuegkvnnsshkc6ralcmsnhll26nxgxvutn@cjirstucn4re>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-2-duge1256@gmail.com>
 <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>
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
In-Reply-To: <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:50:08PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - clock-names
> > +  - interrupts
> > +  - resets
> > +  - nvmem-cells
> > +  - nvmem-cell-names
> > +  - "#thermal-sensor-cells"
> 
> There is a bit of a mismatch across the series regarding interrupt
> handling: the binding marks "interrupts" as required and the dtsi wires
> up IRQ 61, yet the driver never requests an IRQ and the Kconfig help
> text explicitly notes that threshold interrupts are not supported.
> 
> Could you clarify the intended approach here? If hardware threshold
> interrupts are only planned for the future (or not going to be used),
> "interrupts" should probably be dropped from the required list or left
> as an optional property if the hardware line is genuinely present and
> you want to describe the hardware completely in the DT.

This series uses polling only, so the driver doesn't request an IRQ.
The DT binding guidelines recommend describing the interrupt even
in that case [1].

Since TSEN is wired to APLIC input 61 on K3 [2], I'd prefer to keep
"interrupts" required for this compatible.

[1] https://docs.kernel.org/devicetree/bindings/writing-bindings.html#overall-design
[2] https://github.com/spacemit-com/docs-chip/blob/3ea42a6af47f2595428e2870122829dc5e8fc856/en/key_stone/k3/k3_docs/k3_usermanual/07_interrupts.md#L82

Best regards,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
