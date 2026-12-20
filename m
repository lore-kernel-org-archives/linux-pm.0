Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771367;
	b=x25qImal1zs8NxOwjti9HfoaREn5nIJECrmv9DzaJFncZw/2cqBkagoy+g4FsBvTsI9e
	 T4T9zO8B3vaheBE8Mnu6t2nkL54M4tsvh3rJAPkNdYN+Owr6zFpmPAvrEntfGNLlyxLXl
	 DWBqofdM2lA0jVNK0ifBMByu1jlnDsoazDqW/p5AC1FRt1HO8JvL+8uWjYYtuP03UC687
	 Yor6O/nySIwkAy/OKzKQUGPbGAM+DK+ac+aw3cOBmt85OOI8/l1CtRiFKWNK1yXDHh1EB
	 py8aNwwSBkYT+P6k5OnjNdgpuY7Dgj7evHmVA8E18LoFZeCzxJXyPbX/8QwqIlRC3iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:Message-ID:To:CC:Subject:In-Reply-To:References:
	 X-Bat-Referred-Message:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DhcONPR0YJwn18pyGCH0G+mURDqYk9PLP9xLKUD7OQ8=;
	b=lfUvZAJX2A2RSAdGkKrfFjs5Y6pkv0+n2PBJYOUm079buN9z0shYTvIy/XwHrUO7cpU8
	 QW0QE+B0Y2Mf/PM3M6vkpSutwd+yPAS9l2+GEWM35CjA6dpe4idlgRSrYmz47/RQNnSdq
	 3XN0G/5sirK9dM93P/irWlFttv1oJqbZm8GArbqPpY82nchjZkAABmmwGtaAnWwwRJwNw
	 383ATK6Q2dvziAu41GwiXLgru7a2bOE7pxgG8XMXuawroHTnhDeywPkhczUV9mHSDvYId
	 5qx0ePJMKv8AsvrUzDiYPmcoK5MkJifwdo52OWQ8E1KRW3iHcSuyIcdScof+fmZWSIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXKKBITS;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B8E606A31A
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 12:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXKKBITS
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c565de2a18so2321299e87.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 04:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771365; x=1798376165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DhcONPR0YJwn18pyGCH0G+mURDqYk9PLP9xLKUD7OQ8=;
        b=LXKKBITSmgWW47ErTIsdg5Lmpfgormt03RIRCbEXHoN5xvIf666oK0V0Pa+58Csw9t
         mGkvjVTidS1l3Hu+A5d8/v7eL9NwQBDgO7A9Vsf0aX/SD87fpKjcTkqOQ/gW4iWqT3i7
         oLCcTKcYknuFpKOi0awuW1iXMJpZKgbttqu8r6Bosbv22AGNOnSgZmyLTGpL68Nr2qnl
         BtYXJ8/mq+Ge0lht5v5a3rhPWy8elE9RegdVByaQsHuwRfFnyM6RFH54pDP1e3jU0+Nz
         GswO9yxmJ9jvuIaZwTWh/YtSFWghXLXQJHSVehBNXpbyF2KWD3ShgP0fsEp8uWdmV7Dc
         2+fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771365; x=1798376165;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhcONPR0YJwn18pyGCH0G+mURDqYk9PLP9xLKUD7OQ8=;
        b=KFNwd5/K8A2f7qfEfUdwbX7XqMz3nFmD6RQ2OuIg8lDapqK30kPqGtWAABHHr4uTJi
         E9Pe4G2+P9EiYV074FZAnk94WaMCqk/r9KAaZQzW2crdBhJzMJzQfX9IcmFoVOxzCUAI
         WGfecB0QCFfNCS3ILrQ6T7ZTexAsod/aesSYJrhCtlDvo4VVROT+fELY3QekfWd7fCqX
         90L+q880Rvs0IvpItHNXNRbHc84JJIJ42JdbD4j6wpfQ73QRmOUfjcIPkYha8U7B535A
         Dreq4DiMJxNPqkK0XxPOfQRDguPpBjotDZc/vN9V2ZOP5EYA9VItj1QL3QI2JWYt0l7f
         oFng==
X-Forwarded-Encrypted: i=1; AL+hErHyXhUDqpsWE9q3QeeM3fClmVxe5U9sqxUJUx023vFB//EJMyWes9I9XhrDRG9lnLvBqof2A1kK/Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPsbBlXZE3OFS5eP4GkBXmegkzCZiX+LntcmM0Z8kqG7ugMSK9
	iEihONENswm6Vj9QaVxiZkY10Fh/nwXj1aHa7Xd737jvcFv8imi0AdNM
X-Gm-Gg: AZFdTZc3c2+IocSDM7GArtwvNFtOf7GNZ+DttIbF+Xhr1gN1rYTsrGRvoLdBqxirCiq
	YdFKN1uYLBigKDpmjxpwNw7x3gBObj1ubhULrITpgZsU1Emta5EN8P51T0AZuZld7A9HfvBBCa2
	vH6mXDVec2iNfoQANmDr5YNnkIcMtogm0j8YM7F3dfjMefy1jj/c9NETu8ERWzXkH1zC/8vF5PI
	kV/RjAdXGyD51YHcDG6tajav9RQn5NJ7swCBzpfZi8/pTD894oPntcWhO8dguIOxYO21b4P802Q
	RcLoFdGGr3w/JEdmBDSNDOL9eePybxM2TM33mvhv4KvAMFKcaViai56I0x+zETiSW5pzM/5rOih
	+y6ys4E0j531TZ1lcEcNytyxGbiWLGvran0g95wC+rYqU8YBRRiHZqE2WaVk1q0E7cIrDlpCBed
	R1pDXmmng8SqAaSt53zXgeRMgds0hwr5J2sCJ9D9f/d/u9cVEOQVxIFrrwSuuuW6WJ6AZYsoVnM
	8fXCv1AUanxFPnzLfSA3CGTKY87w+Ai/dGQbSsiFbiXanYip/7lOaZhbjWpo7QrgSmcfXCU/oKy
	KOmRa8KmSUQ79FVXG+snhp+pleBEQzWtpf6sDkNu8G4KtSnTD0NJ48UTgmAh4gTNRBYM6MIwsMj
	sczE=
X-Received: by 2002:a05:6512:a83:b0:5c5:7a60:92b2 with SMTP id 2adb3069b0e04-5c5808e493dmr760551e87.5.1797771364628;
        Sun, 20 Dec 2026 04:56:04 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5cfcsm939239e87.45.2026.12.20.04.56.01
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 04:56:03 -0800 (PST)
Date: Sun, 20 Dec 2026 20:50:06 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <1095889107.20261220205006@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Ulf Hansson <ulfh@kernel.org>, 
 Finley Xiao <finley.xiao@rock-chips.com>
CC: Jonas Karlman <jonas@kwiboo.se>, Alexey Charkov <alchark@flipper.net>, 
 linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
In-Reply-To: <153806355.20261217043224@gmail.com>
References: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com>  
  <rLlFCASIQq-NxJPUcGQkCg@sntech.de> <2810628439.20261215224919@gmail.com>
  <153806355.20261217043224@gmail.com>
X-Bat-Referred-Message: msgid:153806355.20261217043224@gmail.com?to=Heiko%20Stuebner%20<heiko@sntech.de>,%20Ulf%20Hansson%20<ulfh@kernel.org>,%20Finley%20Xiao%20<finley.xiao@rock-chips.com>&from=Nikolay%20Vostrikov%20<anergo@gmail.com>&folder=\\anergo@gmail.com\Sent&subject=Re:%20[RFC%20PATCH]%20pmdomain:%20rockchip:%20Keep%20the%20RK3528%20VO%20bus%20active&date=20261217043224&size=0&uid=17&baseindex=16&action=reply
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

Hi all,

> It is still unclear whether the VO bus must be active for the CPU
> to read BUS_IDLE_ACK on RK3528.

I reproduced the abort before booting Linux on a NanoPi NEO3 Plus
(RK3528A, PCB 2601). After requesting VO idle, I could still read
GPIO4 and SYS_GRF just before the CPU faulted on BUS_IDLE_ACK.

U-Boot 2026.10 loaded a standalone program into RAM. It ran at EL2
with the MMU off (Rockchip BL31 v1.20).

I wrote 0x00800080 to BUS_IDLE_REQ (0xff601110),
issued DSB ST, waited 1 ms and performed four 32-bit reads. I saved
each result to RAM with DSB SY barriers and no intervening UART
output. Each target had its own cold boot and a control boot with
only the write omitted.

The first three reads succeeded on all 12 boots.

    1. GPIO4 VERSION_ID   0xffb20078    0x0101157c
    2. SYS_GRF SOC_CODE   0xff380180    0x42554c4c
    3. GPIO4 VERSION_ID   0xffb20078    0x0101157c

    Fourth read          Address       No request    VO request
    PMU BUS_IDLE_ACK     0xff601120    0x00000000    abort
    PMU PWR_GATE_ST      0xff601230    0x00000000    abort
    GPIO0 VERSION_ID     0xff610078    0x0101157c    abort
    GPIO1 VERSION_ID     0xffaf0078    0x0101157c    abort
    GPIO2 VERSION_ID     0xffb00078    0x0101157c    abort
    GPIO3 VERSION_ID     0xffb10078    0x0101157c    abort

Each target was readable before the write. In all six request runs,
ELR_EL2 pointed to the fourth LDR, ESR_EL2 was 0x96000010
(synchronous external abort) and FAR_EL2 matched the target.

Each of the six reads also faulted when it was the first MMIO
access after the request. This included reading BUS_IDLE_ACK
immediately after DSB ST. In separate boots, reads of CRU, PMU_GRF,
PMU_CRU, PCIe_CRU and VO_GRF registers faulted 1 ms after the
request. The SYS_GRF BIU status words at 0xff380030, 0xff380034
and 0xff380038 remained readable and unchanged.

Since the ACK read itself faults, I can't tell whether VO reached
idle. These results suggest that CPU access to the PMU depends on
the VO bus being active. It is still unclear how to issue a VO idle
request safely on RK3528A, or whether that is possible at all.

Thanks,
Nikolay

