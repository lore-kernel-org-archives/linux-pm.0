Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796574667;
	b=saoz+3z1HsflLB6k+0ySFkIotGkCLiD//dG7Da1YbeoK/5gEOHnqAv3IHn0bPOjgbe7V
	 GzMKgm00S1UMWNDzhepu/qToOTkbshHI2+cUD4YJeIQy2avtZVTmSLmAJnvIJFVlNKp3M
	 se/PKbcS+L1VnW1wsrJzp97UdgfBUSJML0eHwDl+EdRG+VTuYS1RrurHZxcODYKYl18e8
	 djLYfUEi12HqpVZe2jjByN/rRwBCQqOAvLmMf3mfhfl1gvUb8OUhSuoSeMgoRMMnE1tMh
	 WwDD3BuOg5oygwsj6cfCvOeHoSJdDgKSH8ksocWRGyGqqiINRWChGn4SAdqtE1ID0sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574667;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=1EBXhdUwiFwf1vM7F7WAstTGZMl9AGitu3n2UwPhJdA=;
	b=AeQOroejLK+Mac8+XGZEq4yxXtNM3hl7MsRUsBLAo787PwK5Cop0MrQDnuYwZxcYEKZ6
	 faC9XWd+5TOExMLvbK+Cp0++YxLUzD9gnJfHcSwOfDQHS1GV1H402aKhfeToGEo0otVOB
	 Yz88Pyz9fGo3E/63b8TgHTZmt8oc2Hj/cgq68YHLtrFzZFopV+fPk4kazWN+ugnB/8TsY
	 kij5Ro0rTuwmXzmX1Xj7ODbtEg8E6smF874P/fM+O4WfT5rptbt/vDkpr+A+oTkBKaEZg
	 2EHCTTv4khN+lKx5xL7pWqyiDefjkhn3x2MBMOX5WZKvDvirkJMXEP/I3iPbcoU534g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fXT3EU2O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0914D606A31F;
	Sun,  6 Dec 2026 16:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0914D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fXT3EU2O
ARC-Seal: i=1; a=rsa-sha256; t=1796574648; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Bs5lmuuOdo1Udox2zh2zKOmhhb82NJ7+bzyGCTmpFAXV8d80pZhkKRUBrRY7vfPaPU0Bk4ANq4kA5fq+IzG0adBlDNIcBSRcL4HdsSHuWtF4G0JuOfZ8gVCfrKgovVKHds7X5U3tuABBuR3uzDTyKGGG8RCI/4VTbIveCDkOqT8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796574648; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1EBXhdUwiFwf1vM7F7WAstTGZMl9AGitu3n2UwPhJdA=; 
	b=ZedSKKGUxQc+sWWFMT7n1tdy/s+x7e+pNYuZ1QsT3mPfLJAGyP6PsjLUgPjI7GJfcNF/SHV7reRc0500Y8nX6nyR7g1XlbXDRC6HLyqtBzpTUq6O6kL7z9zbb88nMLlvnERFDqZUu+iZ0VEwipzl8whAawgE8WMAnZqurbb82Ow=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=fXT3EU2OWyGKmCOJJYPl6x/4md877tBdsealheqNMkG9d2cR0Fph0rSsNQAP6cKM/V1WeB/u68xDUOrxKai3EihWhsL5ZOYAcnb70tyc4+786D0We02USq+LZkhbcRXf6/PyBAlEYCsyJWebnthSXaQJHf2Fpxe22+g28k/cNr0=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=1EBXhdUwiFwf1vM7F7WAstTGZMl9AGitu3n2UwPhJdA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796574645718774.1588933445939;
	Sun, 6 Dec 2026 08:30:45 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Alexandre Mergnat <amergnat@baylibre.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Moudy Ho <moudy.ho@mediatek.com>,
 Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH 0/3] Add the MT8196 GPU temperature sensor
Date: Sun, 06 Dec 2026 17:30:39 +0100
Message-ID: <nLSP-gbNTJSEwsZEESZ0ow@collabora.com>
In-Reply-To:
 <CAFGrd9qc_oQzbhr+FeUABx4x=rK=9EZ7HFk=yrenH-WujUePsw@mail.gmail.com>
References:
 <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
 <Vrdt09nZT2iMW5lPBHQhyQ@collabora.com>
 <CAFGrd9qc_oQzbhr+FeUABx4x=rK=9EZ7HFk=yrenH-WujUePsw@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Friday, 4 December 2026 12:24:00 Central European Standard Time Alexandre Mergnat wrote:
> On Tuesday, 1 December 2026 14:10:25 CET, Nicolas Frattaroli wrote:
> [...]
> 
> > ACK from me for the general approach, as for implementation I haven't
> > looked too closely at it but am wondering whether this also means I messed
> > up when making the mtk-mfg-pmdomain.c driver a clock provider, instead of
> > having a clock provider driver suckling on an auxiliary bus there. Any
> > thoughts on whether that should be refactored, i.e. if there's a benefit?
> 
> A split would not change the DT: an auxiliary device created with
> devm_auxiliary_device_create() shares the node of the gpufreq device,
> so the clock provider would stay on that node. The two clocks only
> report the rate that the GPUEB gives, and the DVFS goes through the
> performance states of the power domain, so the clock driver would only
> hold that read. The benefit would be mostly organisational: the clock
> code would live in drivers/clk and reach the clk maintainers, the same
> way the thermal sensor reaches the thermal ones in this series. If you
> and the maintainers find it worth the churn, I can look at it in a
> separate series after this one.
> 

Thanks for the offer, but I think the current approach is fine then.
The clock provider within this driver is tiny, so the churn of moving
it elsewhere would not be worth the very few times a clock maintainer
would want to look at this part.

Kind regards,
Nicolas Frattaroli


