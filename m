Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026756;
	b=LtpRbFYFOLILadI09LcPpOu5PrgZgBCT2rPGT3kBPAl4nUh8+y9iCD7xSbES8cyaWMrG
	 faPOhB0w6O7Q7iQtsfhcEwEgZWDqKodPk0p0Lo+vNZc5cdMO/wxlyYOnJzrwfDsyt5Zji
	 FzfJCwni6nSGn73pk5x+EqkluWQgsYqGZ1uFidMcDoTChdBetc9FK/OT4UXbyft96cB6D
	 qZXXLJC5da3MxgYzVvXk2u2QiVCp4h23ovujPBAuHfjwXVe9QET0Cl4dWwN2OBJnXB+1M
	 hOKyiIHkA098Sl1g9wmYC+ohrqBizGqA+oDSYtePmtm9xlDHL58LtqlOQs3WDymyijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=;
	b=rUmFXQ0hJG0StD+dBlx9e0AqQGt4r7w3f60wTrAhs11GaecrIR4oQIFo3DfGTZUJ5r5W
	 KOcevFWVMIpIbWk0BqHr4F05TQ5LGiV5S4SrKNK00f6Dv+RmQuJFZYTIlDEZoui+DBPHf
	 ZuS6XoJiSVzq43fKWhL8tg2iDrn/k6Jo3gPOHhoiRfIqL/KKqDqKHejjrbRIWzcLtL946
	 pXebpg7MJhZ43hpgsHD+OMH9g8Neqk7LPhxIvB59to3PmIhPtprZTcrpZLmgD1Rs6R6G3
	 BT54wEnqcW6xBTDwjS1LEPfrkKUAK1YgFWMrkmdd2JKAggdjcVLHIa9y04DK9ImLXoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9E8RhPB;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6B7606A327
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 22:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC6B7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9E8RhPB
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so900632f8f.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026754; x=1797631554; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=;
        b=G9E8RhPBh+1rH3NSo3P+ShAflg/JMQFfu5Rz4/p7xVHIeEuJNkk4uT6ALViH25P33L
         TaiXaSFpMPbwvGwTtvHdnYlF8dD79mbQIg0LsMPiSj3FBtB0fzxXB9ujogPP65vRJWwB
         rqKJuKpK+zNlL+m8VWArYzxjt+6K99gBj64orgzuWDeLRh4a5H3hvElK+gN4UUeFdoe9
         fbRo2yB1z6UK2sQwteCZoPamDpp6pTA4ajjGGjuYxkqEj7rhA4//NKIGx6bJCOAlnOXX
         RvX9WUATE4Z4DPacWeKw4fLcxWSKq7Im9ThSdHNPPHN1uQWtpYISh+kO/OedcJAD+HT8
         6gAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026754; x=1797631554;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jdp0eGr5pcDB1huuFC/W7kANkgtdp6vT7tjI9dUl4Hs=;
        b=PqpAmKuTL2HuI6PI77Hf5gDZXsevSkfGReMOpkD7s2nab2FKC/YcsGEjqpb7MxM4mf
         1LHruxr1ShmEu95YFSSxo2K5nKm8i0FZPXGGjGdHhX16RsokxzQyKKhOTLzowuxrr1i+
         ryBBrChEDinii0UP/dFvQ2ht5JDpvmD0KCIiulPMRC6wgll5n3j4u9E7fS17O3cHyP8K
         6cqfP1e5FgqIBwHq6MASzEGYfs+0U73OX3Vq7oRd99N/6t0z/VnmiEs8o7YZmAllVnYH
         5PyYyMK2ClKzGrDuo1/omJx+NV/mPBbddH8RsvMD1QwCdCLk+EK7v/35yBsU1a0DtXqU
         V2Og==
X-Forwarded-Encrypted: i=1; AL+hErHFs5LWrC8AG82oWu5YF7rA96AaYJSsnKEx767dDmUx0w+hztyY7UT640aIgHICJfYsXtiZalb9sg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1ghaXXXlnO9qAwY4zHoeqoSxKN9dXYLxAJvKSYAk8YpiGStsg
	nOpekQLgWx0NzZtyc9pRET0gcA1TWXZV3s+zszhl34xD5vhSYMzhT2ES
X-Gm-Gg: AZFdTZehSMQpvWI8vo1Purl/lKdgYPytKhX1vO5yx8DXuiko5fxwxXM3R4bf6TyaqYU
	7wcXwe23wlXk6iHMDcpqb5h/UNbnEawfNu8BzImN3kKB7wKF+JHO74IRFNExhIn8iwXIbhVLevy
	BC7zYU4cMW3mysgg+xDZjLwqfTfjGqOJpJL4REkcapHJ/7GGsoHkqye2NdI9jVaIPHrOTnm01Ws
	8u3pVh2GMsnFPysI4JjdEQvxg6CDWEg2FzsM1z27q/blgyaX5hEm7Zw+tfJ8nwAOwvIKOokzr9v
	07DtcsLiHqQXcmvhpziKd2OM5KiwZc+9kVfiduhcdh9w7WIyKk+On4jBAlu9E0zgP9Ec/3nX0QO
	dvBwoZsbb/wys3NdcIpcHGo9hdFSRAnbnmblHNADWn4FL2hyZed3wp25LtvOm7uO5xgCaBHq1fp
	hFTTivCHUk4Uf5UNfvJzqjrx1ooutMdcjzRZNx2+8gOIPokFYyCZqjB0z4V7A/f7gOHfFZ6kpt+
	hx+JZzE0s9y3UQ6PhkcyWakzTMugVtsHS797rB3423c27gBIJ8AHiwgTTuvX9LGnKJvSiejHQ3t
	T6cqhDgzPYV7hGQOip7dkKTb/FAD/PEVNpVCuJxlbc7dy6ZxIfGetopD9zTkSYHNSMO1zPGUo61
	LYb6twvS3OTCPATTK
X-Received: by 2002:a05:6000:4412:b0:4aa:5396:a7bc with SMTP id ffacd0b85a97d-4e33db0e440mr5413704f8f.40.1797026753806;
        Fri, 11 Dec 2026 14:05:53 -0800 (PST)
Received: from ?IPv6:2001:8a0:c4c6:f00:19ef:241b:a094:3f5e? ([2001:8a0:c4c6:f00:19ef:241b:a094:3f5e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e4707d41cfsm1978977f8f.32.2026.12.11.14.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:05:53 -0800 (PST)
Message-ID: <ac8f895eeeda8ec28cdee4b838d626cb4956ef9a.camel@gmail.com>
Subject: Re: [PATCH v2 0/2] pmdomain: imx: fix suspend/resume order of the
 blk-ctrl virtual devices
From: Vitor Soares <ivitro@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
	 <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>,
  Fabio Estevam <festevam@gmail.com>, Vitor Soares
 <vitor.soares@toradex.com>, linux-pm@vger.kernel.org, 	imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, 	linux-kernel@vger.kernel.org, Lucas
 Stach <l.stach@pengutronix.de>, Advait Dhamorikar
 <advaitd@mechasystems.com>, Marek Vasut <marex@nabladev.com>, Peng Fan
 <peng.fan@nxp.com>,  Adam Ford <aford173@gmail.com>
Date: Fri, 11 Dec 2026 22:05:50 +0000
In-Reply-To: <CAPx+jO8trn3vjCUfkWnzFo5vA8m011YQMrBd8WpcAUX6-VM4fQ@mail.gmail.com>
References: <20261126164058.2373605-4-ivitro@gmail.com>
	 <CAPx+jO8trn3vjCUfkWnzFo5vA8m011YQMrBd8WpcAUX6-VM4fQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ulf,

On Thu, 2026-12-10 at 19:00 +0100, Ulf Hansson wrote:
> Right, but rather than using runtime PM to control the parents, can't
> we use the genpd power on/off notifiers to control the sequence of the
> reset/clocks? I did have a look at the code a while back and to me it
> looked doable, but I may be wrong.
>=20
> More importantly, the problem with using runtime PM for these kinds of
> cases,  is that I think it just works because of luck. For example,
> what happens if user space writes a value to the runtime PM's sysfs
> control node for the device? I believe that could break the required
> sequence, right?

I have no answer yet to these two points; I need to look at them in
detail first.

>=20
>=20
> The above said, I still think the series makes sense, at least as an
> intermediate step.
>=20
> Due to conflicts with queued changes for
> drivers/pmdomain/imx/imx8m-blk-ctrl.c, I only applied patch2 for
> fixes.
>=20
> Please rebase patch1 on my next branch and send a new version.

Thanks for picking up patch 2. v3 of patch 1, rebased on next:
https://lore.kernel.org/all/20261211215751.510915-2-ivitro@gmail.com/

Best regards,
Vitor
