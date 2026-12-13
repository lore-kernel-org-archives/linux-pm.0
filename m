Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177571;
	b=kPcKg1aL8AzHLVblOMeBbS0UAHZinJnubv8xVHfeAurv9247Kj3Q0dYjEUgH0AH5nA5G
	 MYfQkSsa5sPdfvpJWIg3WflosuD7NF91CZnFwGNgz08olwnr3XyuPogqbAoJ/7vk97gtC
	 F8ITQfX+s56Bjz6RGv6Nt4aUa3jwYR7NSXA90PVQzvJ8pFSkzF0+H+VZhddirp2jVn7vK
	 hpjTG3a6R0p8dY6lzK4TyyfdOntddyP/+WjUUXzFidP9WH05TITQ8mucbyrmIOq/+HDws
	 0yIkTPYDLKa2uCL76uA4oRwta2N4U5XcDP7ZDoAHVLIYpbu9fVRBlqXx6GfsuoBAgUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177571;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=QrsEFkvRaw2DmjgpXM22D913FjUU2wIUfifEsTQYcZo=;
	b=W714A44aGOmQgMCilg3p8mT2NCVpsmSlH5hBpvwWSjckv+3UBrASMvvZ8aTE+4rexctD
	 nd7GS2n6wUM/tvBnkZj0fk9Etbk1SaH+eB1+qo3wSNg0UMixJhz6OI+D3t+dqqknJ7bMN
	 1UWueYVEjVzpMMeaaJu9oldbbunzF7FMCU7kfD9L03Z++fEB2oh9alc+nh1qFmnr5e8lT
	 BIcBajUznhurM45D0XOzbGNSnASVhre+8FE40QvQQ2WRVu+9tE2ipffuwqn124IekVkfk
	 WCKZCl5SYTFhkwL0T2+Jkmz0JCe6yBOmgBafzDWv8OcJ20GcPzcaclbU8LEm2Fscg6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mythread.it;
	spf=pass smtp.mailfrom=mythread.it;
	dkim=pass header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=ihz6u+Y4;
	arc=none smtp.remote-ip=62.149.158.131
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDB2606A338
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 15:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBDB2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mythread.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mythread.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=ihz6u+Y4
Received: from fedora ([94.34.125.0])
	by Aruba SMTP with ESMTPSA
	id clyqx7zHltleFclyrxNbI6; Sun, 13 Dec 2026 16:59:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mythread.it; s=a1;
	t=1797177561; bh=QrsEFkvRaw2DmjgpXM22D913FjUU2wIUfifEsTQYcZo=;
	h=Date:From:To:Subject:MIME-Version:Content-Type;
	b=ihz6u+Y4CoJViiPUrfL1uszGhgiR9NqgteBZ7HAVKnj4dTisDOBaDrJ8rwF8ZeD4V
	 UkunJLSx8p8+8OqgkCl1k+KgxGZXs370P2OwDH/0IPek9uGbWg4TpD1+NNGp8b05f3
	 /JuOXsY/HWbIoHN6twTiB8wRZDqgpRA3Ku7fhcnuGcxLVMUH8Fd4h/YABqFmvHEwCv
	 h6FgH1glcOS3wq1mgMQeDMTSgmBm2c4qnBu03dFxd1xMSGg9vtsUBqk48MsnfKB7qF
	 8cu31jCLzXHdCbbtAqP8A3k4OExeuvLZo72D09l+GFF/mVOM9CmnIY87tGK8pyivX0
	 4joIRcsKYqA/g==
Date: Sun, 13 Dec 2026 16:59:20 +0100
From: Alessio Ferri <alessio.ferri@mythread.it>
To: wafgo01@gmail.com
Cc: anand.gore@broadcom.com, arend.vanspriel@broadcom.com,
 bcm-kernel-feedback-list@broadcom.com, brcm80211-dev-list.pdl@broadcom.com,
 brcm80211@lists.linux.dev, conor+dt@kernel.org, devicetree@vger.kernel.org,
 florian.fainelli@broadcom.com, johannes@sipsolutions.net,
 krzk+dt@kernel.org, kursad.oney@broadcom.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-wireless@vger.kernel.org, robh@kernel.org,
 ulfh@kernel.org, william.zhang@broadcom.com, zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
Message-ID: <20261213165920.492db17b@fedora>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfGAI+29Xm49s1I/GLK3KnGp+Ep/KvoyrTu+YgZvmmS6oBnGrI7SbxzY2KgjaqZY+32O0BETsyevPdSp0f5z7iEmiZMXbqihQk/Qi1FFeu7QzUtcmdDC8
 8F7UqmhAxaobfQeKGnqWNU3zl9HdTOcZUJJLbS0sqr+VS48tW9o1EpQYN/29qKOfmDep+6k/gkDhaMb7AXCqs9t2Tuj1R/QsTKsncBXC5K5Deix6we2na9VN
 tQp50PT7WmwB45OXh51a9e07hsXXgpwDp97TAzFWaV6mBzKOZQ1UypXC5y20c0Bu3yEjgYIIbkMKb4qFJazdoR2b+1WPFcxa8YSZoD0ClmVqjaI9uSULt4dA
 Yq6yTQpj3mS/1vohT6tJBUoL7o1vpQkGgUvpft/Tl8L08pjvC72K75iSVj1Ov47if13AbGDxeNkgQBoMA1CSQ1qf8SzM/BOB4sqo3uCa5c91bjNsBP4yzJBR
 Jq51/UM2LigmMeZqPmrqpkPyJMCPcZhiBb/X3N0KKZp2sELYErTJywpO9s3vSrdRAMX/mBtDeUuH8AvbiF5fkDjCCfzb6C71Fo6x2I3JjkRrEIBUnzB4HC1r
 C23/ZFpDdjztqgzPO+tPGOXY7cai7dVcE45ZoaBva+Bs/yE86pmgQyNybdBVfIZXrzGwuI1KYriQWPNzcOJQYhHBDYTPK23CD+J7NWFD7pikDdKZ4bl6UtcZ
 O7jTgd0OpidPBpYYxVQNg8uyaPAGuvPBNgHFr3J8+m3fYj4bGh7sTAGCPuGQ1OpVNqlyw/4hddxLXB6Ych3rL5BUukOFXIzMDwJv08Dr9lgWKxvjYyOjKMIi
 koxaFFK5mFXTlppCE+9joqqK07ZU5Pa7EfVdWzzA+gxsacQQx0+u66gLB6q3PI/ZdQfcR4LGtcOK162uMWU=

Hi Wadim,

> Firmware: the driver needs brcm/bcm47622-d11.bin. It holds the
> microcode and initvals from the vendor wl.ko and the PHY and radio
> init data of the vendor driver (as op lists for a small interpreter,
> not as C tables). The format is described in ucode.c. I build the
> file with my own scripts from the RT-AX56U firmware, but I can not
> share it. Arend, would Broadcom be open to put it into linux-firmware?

if you share a mmio trace (or a mmio-like trace) from the proprietary
wl with me plus your nvram, I can try to generate the proper
calibration code, so it will actually works on other devices.
I already did it for many broadcom chips, bcm4352 and bcm4360 too, they
work perfectly.

Alessio
