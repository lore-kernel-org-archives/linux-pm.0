Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184216;
	b=pBiTjZUv4CiMSaVf1YpPMOSxmiqlpmndrw9m/tVF2jc6EzstCEdj5pgBNPlsebskvwYQ
	 u8lk2Bd7kSqIPd770pSOqpHVPUOzLp0J/gk3XDummufSjVi6V3nQ/7VZxZcQY22LgVnxs
	 9tCcj3uaYGweg/XH39L9xU2M7sFz9MVrfZifnpNhWwexS+cJzcwBCxKoYKMBJEU2PJj7A
	 kHBZ9vOgni5RJSoA/awyjv0kA/fWEHYACDsEGlHr9Sm+qZTmW7G4HYmdpMyrFXjIPGIBL
	 tEuGT0dfoBTk+6ndNIdtHfkCPNL8/SNDxRRaYqAJRw8a/VmgYfYU5McIXEN7itwV0gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184216;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
	b=zUlovos9Mpv31Rlpr61PZfBFEe97wcAcuKt9GbpnRZFsiv09sa4IuJuWD/FY8XbRi4jz
	 aJ7J3fnduMX1B/P/CgLBs5calj15s9n8NsgBvQatB4VoNNddUtvcfDJCIwA07npOVwlQY
	 fGCwv6CyFnGV5ZjpRree3Y23MVXIm5eRuijBgvubBG/mSTsB+sYSJ6tn8GxsLjxlrcAc4
	 hnnUB6wum6mRBBENEEny7JiLR0dKOuE3eH0F6PAsQ8ZEaZfFUe/gy4XFWNA7cZb331t7l
	 K3WxEFn9331U5W8XseZLSlNc0wn/8tNNnQRnebGBQmHn6C+1bsq8NuPnTHfYYkBNJxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="XvPjZo/l";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cev4j+4N;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46260606A327
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 17:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46260606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XvPjZo/l;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cev4j+4N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184215;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
	b=XvPjZo/lllWMe27VU177tjej3YpOFA2CCDBO32kNiD2QxRVOP9ayTAT/S/ZHDfPscXGqKQ
	BPcjMY727qqdwjjvghEqoswtzfWt1+2TwVrvb9YkCrIkHgpCzQ6lOXx7C4wNhBpSZO87Eb
	O1hRN7Tf3DojvmaJHtmEkvuscMvrBo8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-465-8O4khncuN1eJ096iuIls2g-1; Sun, 13 Dec 2026 17:50:13 +0000
X-MC-Unique: 8O4khncuN1eJ096iuIls2g-1
X-Mimecast-MFC-AGG-ID: 8O4khncuN1eJ096iuIls2g_1797184212
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so18287955e9.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 09:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797184212; x=1797789012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
        b=cev4j+4Nsw7xbGLShJ5Ne8NcH8ScaJn7y4AiwofNW2/ffproZAwn6LtEthD17HI6+h
         IWRf1rtjqTtXFc3Lud18Ic4XAtMlCquexrEKHgA1o8SY2wFQ70cJLlFTd/DQJOaZFwxu
         NLPMjgm5yTh6B27W6cZg2FJ1B/T1258a04h6bWBvszom0U+qmf/AEUlQNkLc8ym253Un
         bjtFFjGVdV10zPOcFh43Gm0Y80JQjzcRyfAoywDcIuU14eOZlEHGf4Vqz4dqAmt9p0Cj
         lAJs08oZOAy8mkFkb/8zOf1/vXEjQb3ta+ZlooZ+wX+E0laP7zPVO/TT8hOQ+VB0wp4s
         l7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184212; x=1797789012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
        b=OKWxlrf3AIFXgcUt6pBw1CEzb06L0RMDgvNLnyFrAERrqFAMegwMvxrjSxo6ZvfL9Q
         uWi5aMpkAb0dGqa2GCWTndQJggNxnMOAgEK3ZfM9Spi4XQpEOrkccjfpLJaEQzGBQ1yR
         VP+JNEGAVaduPi74hNGHoeE/i/9W1ItFQBwI5eF7B1Aj4eUUAgtLRPdUvCdcvuW/UMfD
         VPAFKaNQ9XyOgGoUvLqZPJBn772M2cyvRSjNaub1Okm4b2KqBEZTNe1a5yIMvfYLAEGv
         Ld4i6YaejL9x7ri+epkgbmOn4/e11mBMbbgHOhGkfZh0e1DUSNftupAYtwlJP2HUQHHV
         l/Xg==
X-Forwarded-Encrypted: i=1; AL+hErGHKVSmPkjj00B6SLTmwUE/0OSE71Nfoj0vj06Xl9+vYZ43cLv87LNliMbO1kX22qrdM7wMRmG5Rg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/gu0RL71J8rl2q3GVAp5uYcDW2Ye5a/d7SnidbuaeBy1a16Yc2
	ClvYngVIrploywoFIsrXxC7q6WQqtET+VhTPm39cJ7DeV9XZ1nxnHRnbdsEjyDSZEDzWhJM8xKV
	BP8gYA2X0SYRovlUfsVn9TFclEYxvEPq7TUpnKFWetYRy3emrl0rfiXVB2Nql
X-Gm-Gg: AZFdTZcqZKVld4XEI93cFIqPRk0LPF+eDmXZv1HpMIzaH0wZiZzdQC05FzCFgxwVjlV
	Ps5iZg6zAuYQ9u2eBVH+dWrsXc1hnOxBTtE+Q0pLag+uVylWeSOr5pZuFUl6u+PyT1thxu6g563
	+4kQ0XEU/veBB+Mr+3xeAnr2ql+BGYgf/lqoCVTX+xfz0+m1UJvwLQIxCM7CSK/6usFXRpgUrNk
	hZ+jjJs1UK3mk6cMhEg9Wqn8AqbHw1ZbXPgkwhJiTv+spFA4Fgw42PSEA7I6kdijbAQvCDQ13fS
	ud9NhUYTbUYRXJ8J3/dNHyedc6ObvgcpuCs82upkItYntKLf+82A5ESi11OkJy9xmzzXUe+MmZu
	LZBIji2QyyPgd79ee3mggMD2NkNES4PRtkZMUlo5tvR5bKglelIJ532gz9fK/pOVzIxdHIvkmU9
	1ilrowSenNYRPlPrsqg9tl85Dxgi9E7XDjFP9luBOs3wogUMPvwZoy6eoNcjEX8PnpCa+XOabAv
	TbGWTKgngmcfpZjCCvITjL/qlHPhY5z7oH+1rUylSN1aLrO/o5NOh3V
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr67644065e9.11.1797184212288;
        Sun, 13 Dec 2026 09:50:12 -0800 (PST)
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr67643765e9.11.1797184211948;
        Sun, 13 Dec 2026 09:50:11 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm209612775e9.9.2026.12.13.09.50.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:50:11 -0800 (PST)
Message-ID: <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>
Date: Sun, 13 Dec 2026 18:50:08 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature
 sensor
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org,
 alex@ghiti.fr, lukasz.luba@arm.com, dlan@kernel.org, rui.zhang@intel.com,
 devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu,
 srini@kernel.org, linux-pm@vger.kernel.org, spacemit@lists.linux.dev,
 krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org,
 palmer@dabbelt.com, troy.mitchell@linux.spacemit.com,
 p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-2-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-2-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - resets
> +  - nvmem-cells
> +  - nvmem-cell-names
> +  - "#thermal-sensor-cells"

There is a bit of a mismatch across the series regarding interrupt
handling: the binding marks "interrupts" as required and the dtsi wires
up IRQ 61, yet the driver never requests an IRQ and the Kconfig help
text explicitly notes that threshold interrupts are not supported.

Could you clarify the intended approach here? If hardware threshold
interrupts are only planned for the future (or not going to be used),
"interrupts" should probably be dropped from the required list or left
as an optional property if the hardware line is genuinely present and
you want to describe the hardware completely in the DT.

-- 
Best regards,
Iker Pedrosa
