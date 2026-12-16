Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453810;
	b=YF+x+QKVF6BQaJfg1AF3bRsJkQdYbin0jtZRplMB0teJKG+dzLVqrUsu9vQwseJcTLEH
	 YPRI8lLydXH90qemSf5z18v7KP1p28Dr3PVuGEaZvd6nynvqEwrUPmt4lLjZH4dBw5CbM
	 kap7CT4iQ3voSE5BPjYGvRMoeEFtRkTeMMB9wLCopTqRlXRhDuTJkelhgtxqw8++dg2Uw
	 XlLGmv5PLyhOLnICgnEqVGSiSz91y9qQObwjfFWQM95l+HaoPWidAAEKQkepZktQkq345
	 ZdjwQSWSqTfEZTgzA4y97d02Ish9q9UXdK6fyhin+s0Iph+4jNG+o5/P7IwmKNj+CxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:Message-ID:To:CC:Subject:In-Reply-To:References:
	 X-Bat-Referred-Message:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d7TOFsg6mNSrk77dJP/twIOmXtEqP4vWo8X1S42CghU=;
	b=0+rtZIEN9+wgPnLIU7mafIw3zmnpkN3dPhchiRLE5OkOurgqlRZKuwmXwfaNSxrs0UKV
	 q4NKmgMfsRkM/FpC8UoPsri5hwXZRJFvn8kTjJ659VaWYZXLBzRz/J4Ce8pmA7fLHnmjv
	 lBZ97EGf8G9fL/G7gKSeas8h9TgdNcBIi2M5/q/9HGZGVr/IkJomB54fRTiUwVYDftn68
	 hxRuwGmExGsdVX8NmsM90b6LPQPEb2gVEHwFJ5LXiFADUnH3kQT48S4LOs2DtrVijTKLD
	 g3MG3eu8GwGaNd4rs0hAlD0YtVfSqloOKPRjvGfEP2gKeCoJtjsGWd1T7lid2Gq31nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0XOVL04;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA73606A334
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 20:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA73606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0XOVL04
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so1488989e87.2
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 12:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453808; x=1798058608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d7TOFsg6mNSrk77dJP/twIOmXtEqP4vWo8X1S42CghU=;
        b=r0XOVL04PozA4F1GyXidx0YO3xlmaTYMbVMUtU98ewOyex5UeOpQGk+pk2IdCUPzC5
         k6frVCOxFORw4BCmlqklRHpMUIsPat4FgQT8QanKBtTlTG+8mJB3pPf5SSpzoloAeCuS
         fqW0wA3lIMXhksjTIHHrkwEoIFQXg8Iby6J38aFiDOsqIPabf7AYZEtZG7QVXUnbBsYu
         nAtw/raJ3wXUbD7aHiAuVfWvnI4e7xsukAUNehFbHeWXR7343t6MzBSJD9w4wfxoK9H0
         B12pl+pQxQJb+Yucsjxk7mdF1hHsYzLZHYwVOJ5RwE7QMHWAHzEX81ADDiaKCj3ihVqd
         tkLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453808; x=1798058608;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d7TOFsg6mNSrk77dJP/twIOmXtEqP4vWo8X1S42CghU=;
        b=fUZ1VDA4LGiwn1VjBgxe3r/bRDy9mXVHK31J1R0qwOgVnQDZZwLtRRMstf30aKn0Ic
         xVXVhjgw0pPRb4tWH5e3/AmrorCQvgSC5KZbgcir7YZa/E4Rt//j+LTZsC0cQgwONIBE
         qXwzHh7IG/NHjAUtwuXk2lEVFdM1aHrnqdI3ZKaXME0mRjFP8S67luCj6vjVwUObVIcV
         Uad0EtDoYyKs5Sgxaz2scg0ab10n5vyzdMWV2XZilbUEUm/c/DhlXpFIwgoMMO6xBqBC
         e9vYVT2rvYJo5dHpIg6TWWC3Fr2OuMHXNjmfJ1eeOrmOXh/lCpJbTSWBpbTN3g0uy+sT
         kaMA==
X-Forwarded-Encrypted: i=1; AL+hErE0PpZHy3XfmgiG95IsbUrz1YqibNk1vSSjDCphpQ7G5iYFdp6A5icUmTOOwjqXrkOkCvYych16bw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQH9LOLO3yZp+MpzALqP3AgGpM3VIDTTr5mAFp8qnFM+mJ75Ri
	EtT5zmH2cxIO5qMBuPCwSlgKNz3fYoBmK4KUF7PoVyfDpqOrZU+WvqQb
X-Gm-Gg: AZFdTZe38C2cGv9EyYgeXmpih/MhL9aRf15h6dPCYONvJ2i/iVZEQREcNE2ShqNZeAS
	MLfg0yB8p61KVoa9Vg3DfVvqoWG5l6EFHccanaUtdSdb7ZtUDivNite2PtBGnM1Ffhhzbeewunn
	de0EdMXpaGIVGOw7RyDnvDVbpyLeTJzdKyVMqEaSPAXbnKSCta9tP6SHrM7BHCR18UQEV3WFsLl
	7tByMMSli8/uKmFvFe05BJ2tzmBcLD3LbbxCSadocUsDixi73JFhtlJ/mZfoDSQp5bYdixlNk+T
	SWrF1KAr8YgYGQgnZClR8OaB1GkZl2i4RQsw+W7i3VNAzUy17x77OV5dLzwfPhGZxEwujoiHuYI
	lzlex/6Quj0aNL/0CMHDnnGxjJt549HkOSyIUT2w4FOSRcPSWsi0JClXh8SKxkI2PGQkCh0ZsFc
	S9mT4qoV+HaSJwEmupbM7Vmqfupi+XCYi3/OJxrsba65UuPYi2BY+yCI7kFozpEzRKl9fqWExgD
	3SLP12FAOzJIJ820XEVCb5jbxRGRaHCwZIpDYGG05QANvjmKhsLAnMWxQxFx6Rny47fmoGENxTj
	rkEpL7uztrSWvetXKmatKCzPjQYxNr4Caae5D5SHi4UUMIg60HCn7aq4sw==
X-Received: by 2002:ac2:5bc7:0:b0:5c1:56f2:fdb0 with SMTP id 2adb3069b0e04-5c54dd26851mr842916e87.34.1797453808102;
        Wed, 16 Dec 2026 12:43:28 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a25sm1378345e87.13.2026.12.16.12.43.26
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 12:43:27 -0800 (PST)
Date: Thu, 17 Dec 2026 04:32:24 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <153806355.20261217043224@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Ulf Hansson <ulfh@kernel.org>, 
 Finley Xiao <finley.xiao@rock-chips.com>
CC: Jonas Karlman <jonas@kwiboo.se>, Alexey Charkov <alchark@flipper.net>, 
 linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
In-Reply-To: <2810628439.20261215224919@gmail.com>
References: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com> 
  <rLlFCASIQq-NxJPUcGQkCg@sntech.de> <2810628439.20261215224919@gmail.com>
X-Bat-Referred-Message: msgid:2810628439.20261215224919@gmail.com?to=Heiko%20Stuebner%20<heiko@sntech.de>,%20Ulf%20Hansson%20<ulfh@kernel.org>,%20Finley%20Xiao%20<finley.xiao@rock-chips.com>&from=Nikolay%20Vostrikov%20<anergo@gmail.com>&folder=\\anergo@gmail.com\Sent&subject=Re:%20[RFC%20PATCH]%20pmdomain:%20rockchip:%20Keep%20the%20RK3528%20VO%20bus%20active&date=20261215224919&size=0&uid=11&baseindex=10&action=reply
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
Content-Transfer-Encoding: 7bit

Hi Heiko, Jonas, Alexey and all,

I'm withdrawing this RFC. Moving VBUS control to usb-a-connector
as Alexey suggested [1] lets the NanoPi NEO3 Plus (RK3528A) boot
with the stock VO policy on v7.4-rc7 and Linux 6.18.67. I backported
fc12cd6bce1d for the 6.18.67 OpenWrt build. USB 2.0 and 3.0 hotplug
and reboot with a USB SSD attached worked on both kernels.

On v7.4-rc7, the USB2 PHY used to detach when its probe deferred,
briefly leaving VO without consumers. With the new DT, the PHY stays
attached. The trace shows genpd skipping the first power-off
because the PHY isn't suspended.

I also tried Jonas's suggestion [2] for VO alone with the old DT.
Clearing GENPD_FLAG_NO_STAY_ON kept VO on across probe deferral.
All four normal boots and all three with fw_devlink.sync_state=timeout
succeeded. By the time sync_state() cleared stay_on in the latter
case, three consumers were keeping VO on.

One hardware question remains. In separate boots, 1 ms after
requesting VO idle, reads from PMU_CRU, PCIe_CRU, PMU_GRF and
VO_GRF each caused a synchronous external abort. SYS_GRF SOC_CODE
still returned 0x42554c4c, but the next read of BUS_IDLE_ACK
(0xff601120) faulted. All reads succeeded with the same delays
but no idle request.

It is still unclear whether the VO bus must be active for the CPU
to read BUS_IDLE_ACK on RK3528.

Thanks for your help,
Nikolay

[1] https://lore.kernel.org/linux-rockchip/162956978.20261216234104@gmail.com/
[2] https://lkml.iu.edu/hypermail/linux/kernel/2604.0/07434.html

