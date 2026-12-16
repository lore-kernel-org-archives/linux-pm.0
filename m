Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455806;
	b=MCYsQ6ZTfAkN5Nk91YZ9VEESHhz9aeqbUDX+pA2cdLjRSQkF6s7iOV7AP3ap1a2kMTfF
	 B5OLBlwziVyCH3CmljKowZeyNzSMok/ykEBNzeGAT6MeqJISWRRgu+KzWAuJcliT/12g4
	 AsXwqrvAaOXRJNYka5nnlNoFR+ll0UNQml2aimKmf5Kyf4wgIyIhkHygujhzj7R5Wvxct
	 8oWiT0aGaCzUtXD4PfdI+p+/COlm3U+weahBEni94Wmki62Hn6kiumtFIyABGiKM+iIS4
	 i6E/3o9Y5MGPG8W38Wci2EAABPlfgHfgrRG/evMBhKvG/AQhXEuywTSyAHFO8gexCiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
	b=muR28kKkPxPsnT2jm6XgfDDSykY2GUxTUD2lXDjbjfnAJh7e1bQSiG29FQ+X5W4Seb55
	 PRWr2iuY01dctwj5VT4mfZGxMWimKi5P5kKDZLchp/o2+iCmVOXOEa/KEhb75Pqifon0d
	 DK8d80Xc0KqvQhF8wUr3VXI3dlmalEvlbmc4m7ktjeb7JY+J9587F0EQqqw/2esaxRiNm
	 /KWYFavDwW6byAm/WrjQPY8jNb2cTWpmsqXmkyOtBLd4+TrYJqji86+Q/gLo/HpdVmgs2
	 aU6un5eFTB3IM9gsVOHZOQPDNB5C2YbQXwvA+DXvwTpr5jjkrz0QnkGmM2/vM9YSuuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nli2cuZw;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E96C606A327
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 21:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E96C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nli2cuZw
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so35531a12.0
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455805; x=1798060605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=nli2cuZwirouNx5dlPb7V9w4LjevTWD+DX4g/aFFRikQetxbwLTlKdTL/pMq4uObfC
         irDj/5m6a8Z+o382EjrDy3HtHO4LT8NCr9XP6/snpwPD/mhGkW1QSSoCTVDM/tfxLo98
         j8GR0mFN+XJ9c1av9oSbxjpi3LEjYuFyaX6UmBU1gzHK+wC1hqieeeFYZ6vjjrt8Vipo
         D7JAcgxm45JdWM74xH6fHP50/AeRNzlmuUyNYoVtvj7BccNbFmyKpevTlta1F/9J/Eg1
         9fmSjoI8069SBHRn2T4mKWjIxSgf0u4h1ID6Q0BLshlP+1FMuDG0YTjq3/DBL18oBQir
         WhLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455805; x=1798060605;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=sgLPTdThKFeMOAGJ2nYPRwChF+8qwYiYNOpA8KfsskPGyyvsJQJrzTcQDONt6XwtsI
         3spQRt4NfNdOMbn/SHrZDUuRTSCmq8tPTBpd0regpo5MMSppVyYCcx6BD5gh0UnkgP/F
         EEansmOpPhnPpuZAomaslOG/Pq0BcnznFXIfZu4QNoKBFdow0X07j39FlNCQfPf0fe6Q
         AeT49CPhJ8CMQsXkryJTfLaZiy/YaJLSMgdix5MzmjMvFcRyC9tyeV3tARxOkVXl+/2b
         mgId1moV06nesQY6LFEh7bsGB5MBRBF1ja7ANXDWbMqmCgRQ+MfDxl6nbQLyU9E5lYE2
         z2YA==
X-Forwarded-Encrypted: i=1; AL+hErGb7kk56LSswb59jcpM1BRK7hemyrhJnfo5ZyxVpsAMNnytT0WXZ4ZFL4cxUC0C5viDZdKHwLVvOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjjmFK+anNnqDdrEJBEEQsa4xC/H+sFVt27FkKrsh4R0r8Hb53
	uFLQ09aWKGRH8Q9n+45CsFmDayjJm7Z9cWGh2wcOwsXUvMvPKAPhe0td
X-Gm-Gg: AZFdTZczls1CHVNyHmI4X6cHRHjlgJGObu+AIvJ6g0inAkDb//3S/ST/PRUyIDUoUtX
	OLFVPjMskQV7pBOTx7NMnQ9njgjBCaWssWaV6IWmNsIqYbzPk0LAjS5bMsFUR5z1EDFx17LOkhw
	ZVXQk1cTYnbOFcXqK+UxUfo1lZbPvaRDFLewapoz2ZrIJixNHHWh6T+a135fmGrA8pfKeahRGFw
	qH+rAq6xk2E04ZTDJtXnXKb1n2BQlubw0dDaZACvba4zmRCyM/Q3XkyNel1ygJ95Y74MhSzHCl5
	ebSdsyyPDv4/OOBq7kYGVDXqXOtoJtoZkggLtqed9fJmxLXJqrs4TiFUyA2XOPMSFmRsZ2xBJ4D
	WD0xpzP38AyLEr4pT+vR8vQu9CZrdpcBg4CI2RhICDbIi4OAnioZpfwwl4dfdw3BABqceRiL1ew
	m8kJOErpSzvu+d3izIW/YzeRi+n+lACmh52NFaI60r06kwysV03G3dwvTLBgr/f+2zjfHq4XCwL
	CiYX0OnHaXK242h+uPL4ncDbTMGv2X1ZhSLsOg+ZYf7fQKWSPVm+u+jjtOftw0fdNbrKYs/6GnN
	CouYi4Uu6MFk/N1WLpTWaYnuI/PSol+8nUf3DYE+nNxQPg5j
X-Received: by 2002:a05:6402:1ed5:b0:6c8:7f3a:5a09 with SMTP id 4fb4d7f45d1cf-6c95e0c462dmr2609217a12.1.1797455804448;
        Wed, 16 Dec 2026 13:16:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650fc9sm2297661a12.11.2026.12.16.13.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	arend.vanspriel@broadcom.com,
	zajec5@gmail.com,
	johannes@sipsolutions.net,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	william.zhang@broadcom.com,
	anand.gore@broadcom.com,
	kursad.oney@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Wed, 16 Dec 2026 22:16:39 +0100
Message-ID: <20261216211639.224928-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jie,

On Tue, 15 Dec 2026 23:25:49 -0800, Jie Feng wrote:
> Doesn't make sense to have two people send it. You can add my
> signed-off-by for the patches I put on openwrt.

Thanks. Then I keep sending the bcma series (v2 is [1]). In v3 I add

  Co-developed-by: Ho Jie Feng <hjf3108@gmail.com>
  Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

to the patches that overlap with yours on OpenWrt:

  01 dt-bindings: bus: Convert brcm,bus-axi to DT schema
  02 dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
  04 bcma: Translate core addresses through the bus ranges
  05 bcma: scan: Fix core revisions of 128 and above
  06 bcma: scan: Skip cores with slave port at address 0

If you want to be the author of one of them instead, tell me.

Could you test v3 on your RT-AX55? A Tested-by from a second board
would help, I only have the RT-AX56U.

One open point is the compatible: you use brcm,bcm6755-wlan-bus-axi, I
use brcm,bcm47622-wlan-axi, like the bcm47622.dtsi. I keep bcm47622
unless the DT maintainers want it different. Is this fine for you?

[1] https://lore.kernel.org/all/20261215223908.177979-1-wafgo01@gmail.com/

Thanks,
Wadim
