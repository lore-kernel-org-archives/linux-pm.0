Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960680;
	b=bMZpDDFF/hwsuTrc01wug99zM8lzbKUjTveN3uhI//TydYBdwdz86Rsje62K/sKa03gm
	 wcX0XTj/WuYpA4bEuy4SyDaBJ1kwuZx6zG3naugG9HRe8viqoW6JIcVQON1B5WOGJ0Rj1
	 lm0sEK1fFq3rkFMYRCuLgk3xjwbbrRKAK2pMZFmfd7AR20STfwQBMT/DYeg4unnG6r2xa
	 oCtdj1ocHnUhgJvy8wbpitTWD6BniPX80NP4zi7cCkqIL5laOQ8zMPt/rcdOCWsarBxNJ
	 CB7m9V4kZl4dHYLBWOCOFvcLUerDFMbvuDKzQd86wDGMr0zmsvqEfofOjcLpYmQEezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7nDVn7QQ8uvutQsgHNuEiUX26YpZBUimElrNs0LDOmk=;
	b=SX5pmWQLIrzQWlT4Brh23iewt6g3XTxlvuXsAr/45HY1BMFg+OFkPNrvb1ysfSmETFFN
	 VYv61mVefAcsG0EjhbBYXO8bZ7Gaq+uk89nlrayAcdPkFDZv/zA5fi8WSM1pOc0cfIp/N
	 hTcB6gtD8k0DB88+wk09ufO16T700Cio3pHSKBo1Wp8KoH1LOsNHJ/YUIEtFEl5x1dafM
	 O2EuCDqMm2mTeLujRT4jfg6EpPMscinA22+FhnsGaifvfJpLyTSOPtHJ5jnZSW5akcYBB
	 QAYG2cqKNTDTh3UHaHHVu1eEZKeWKSzUnp/FiuK7yaK0eYOgXGuYXGq8JJVYs5f4eSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PEpxObS5;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A413F606A325
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 13:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A413F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PEpxObS5
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9213659143bso116228996d6.0
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 05:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795960678; x=1796565478; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7nDVn7QQ8uvutQsgHNuEiUX26YpZBUimElrNs0LDOmk=;
        b=PEpxObS5O9gxY3fbAQ/hhgjQTHerWJzGmn4bVwQRCAs7QB1QBHkyrJ7CQXaxUMNZJj
         eFG95zPJoXENq9npI0wN472YmVhuPBlnvr2LWuatXzZBNmq7a9Qa3BaXMZJiMlD/u82u
         5ZCeOY1cs7q6I3xsl1veQBOQytnJ0K8Vsx0hg9Ne/RZ+v8ej8aepFxJezxTVZAhvshnl
         j9pN41ElsAqZiYe9vRt1QUP1fA0JDsmmmmB7W0ujWmf01crEUuZQFR+e4ghYIIMFFFbS
         qDsq1CxIydJMkx604UGVb63O1dUqiv014p096ig8ZK5w6Hp+cbIbGYF8r03jbFUbx9yi
         dg7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960678; x=1796565478;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7nDVn7QQ8uvutQsgHNuEiUX26YpZBUimElrNs0LDOmk=;
        b=tIiJvmragUsj4HuONDrr/xE2cCHsyxPNZ+TEEV9eGb1jkYo6i/2zBD1f9DNR+QA2hG
         TOxp1LhkFsU4KI3awdvF0CXOqFtOUey5S7oAOQYncTvta6wkMv4wycTwX2HDwdA95Qo/
         ESMibzk1181HfaVeALRrdNPMlZ5TqTG/YKVUpGuVXq3qI/T7zeM/+7XRmEDYZmXNgMh5
         Wcn1+VAU9fkhZQ0zu4Y7QfhuRzTN/O/ddLE5TNaAnxBWBB+RL5Uu5a/lFqkJnsjLhFlV
         aqoeNkDzAGgvsktwCpZuLUp94llQJ/HRvaIheLbXp1tyi4xqYIDJDpmjLmNIKlulF0jN
         dzng==
X-Forwarded-Encrypted: i=1; AL+hErE1V4G71jVCn3kkEyikpy4r+EfyJg0AzJDXhW7hmFjWHi4ZmvFERQaGjQUxfHARrAFLofvk5gthEg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+1s77nByyI5S1byS0rvbumDSDJypMWh/f/Y5gvzvJyfLB4Gngw
	Fssctecbr0SI0SSBXCwVlUYBPv4R8P1GbIlfpYmrbw04xwH4OuWBO6/ZCHdOAP9vJniQob6vqO4
	6JKO9N/yNiQ==
X-Received: from qknre6.prod.google.com ([2002:a05:620a:8e06:b0:93f:18ba:bf7a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:838a:b0:949:7497:7c22
 with SMTP id af79cd13be357-949bab72ed0mr5110351985a.80.1795960678155; Sun, 29
 Nov 2026 05:57:58 -0800 (PST)
Date: Sun, 29 Nov 2026 08:57:56 -0500
In-Reply-To: <179549408701.90856.922626687148@iav.lv>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123-b4-phylib-mac-pm-irq-v3-v8-4-e9f706e79614@iav.lv>
 <179548270110.3135.13757603939004535921@kernel.org> <179549408701.90856.922626687148@iav.lv>
Message-ID: <willemb.1480725d820b1@google.com>
Subject: Re: [PATCH net v8 4/5] net: phy: run a postponed PHY interrupt
 handler directly on resume
From: willemb@google.com
To: Igor Velkov <iav@iav.lv>, netdev-bot+sashiko@kernel.org
Cc: iav@iav.lv, andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	tglx@kernel.org, linux-pm@vger.kernel.org, maxime.chevallier@bootlin.com, 
	lukas@wunner.de, rafael.j.wysocki@intel.com, wei.fang@nxp.com, 
	niklas.soderlund@ragnatech.se, paul@pbarker.dev, 
	florian.fainelli@broadcom.com, opendmb@gmail.com, Thangaraj.S@microchip.com, 
	shenwei.wang@nxp.com, Haoning.CHENG@cn.bosch.com, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Igor Velkov wrote:
> > Can phydev->interrupts reliably tell us that the PHY still has its
> > interrupt requested at this point?

> > Is this read of phydev->interrupts really serialized against the write  
> in
> > phy_free_interrupt()?

> Agreed on both: some resume callbacks set the bit again, and it shares
> a bitfield word. I will gate the rerun on a separate bool that only
> phy_request_interrupt() and phy_free_interrupt() write under
> irq_pm_lock, in the next version or in a follow-up, and update both
> irq_pm_lock comments with it.

Please go ahead and post v9 incorporating the phy_free_interrupt() matching  
fix and the separate bool under irq_pm_lock.

--

pw-bot: cr
