Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626213;
	b=LrOjQcQ0XBJ/rN1SOp5VQJW2790k7oM0gn6NmmOsPGUNFERJ7rmsy1ZqTZRKfYc9qt42
	 53m7bMps0Tltf1BtTJRRz9jTZOL1soxwepB2jLH4FBbmraapah6IXQnkHyqHholLIfhb1
	 zLeVVI7ZuGqEdME9MKsCmG1MPEAS0F4QUEEc7DG16bb+Jowg+lQRagxZBshbptkqiYfgX
	 Wc+VWaoRzybaGjTX7skkb6slptDH+ZWsHWKf/jPSzlxYYPINFyixpcHCR/ZwmowzqSTX7
	 bTYFWTdCArbaLrFXEvRtx9+lAfWlhW4j1dIW8M3lGUTfGpyWU7vkXfp0cE/mnQYZI9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626213;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uWF0rkFnoSwMN30zQP6c+0H4v5Cfk0eVKXa2+yQ70fs=;
	b=Xyi5W3jhK57nHo2ZBVKFqs8e+ez6AZploon5EHCTfteNQK7X1YE1xzGG5hs6wiYewHIe
	 b9YTgZwyYQRswGEd2MTNC15yDoxS+R5Mb/nzKd+6b4TVqOZMy0cIJiNCNuHiKucT3CUB3
	 c22U9Hm3SSa7oKNXJv1YzTX6dgTNx0KNEh9lo2LkL4ygibtH04vp3xkPnbyngyTcErANe
	 caNELcYhSwhd4iF2xaXjzQ7qBrfOZzK715ZTWwgCIb6qMf6iiCi5ihCwgprZGf09kTORk
	 GKqepfWPzuEh/wiQOdkcoVwScCcWlF/WxLkQZ/8cr7a4COXHnOJbZq6B9sGmoR+hGsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lbJxQC4D;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A79D606A682;
	Wed, 30 Dec 2026 10:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A79D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lbJxQC4D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=uWF0rkFnoSwMN30zQP6c+0H4v5Cfk0eVKXa2+yQ70fs=;
	b=lbJxQC4DOigYYRt1ChQ3zK5Og9xzNrq8Y57Nxt/mX/LiyvpPnx5KJayLb4bBl2
	nYLNdh5WRF/+Nv6faVv7D3oTgPvfyJzyq/wYwz29ClWpRMszuYDRg58leP3BnZcj
	UYPyAIHl54ODRciMHm1mrnNmNE0Gfz4eVJokOKrH7vCQI=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3N0CN2zRrmqyQSg--.53405S2;
	Wed, 30 Dec 2026 18:23:10 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: andersson@kernel.org
Cc: konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, sre@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, i@seaslug.moe
Subject: Re: [RFC PATCH v2 0/2] [RFC PATCH 0/3] power: supply: Y700 PM8150B
 charger policy (RFC)
Date: Wed, 30 Dec 2026 18:23:09 +0800
Message-ID: <179862618947.13120.7992928083013934917@163.com>
In-Reply-To: <river-v2-06-power-y700-cover-20261228@163.com>
References: <river-v2-06-power-y700-cover-20261228@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3N0CN2zRrmqyQSg--.53405S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUYCztUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7A4CBms02443+QAA3i

Hi all,

I am withdrawing this v2 series from upstream review. It depends on the
unmerged PM8150B charger base driver authored by Jiekai He (ShioUmiusi),
who will handle the upstream submission of that base work himself. I will
not submit, re-author, or take over those base patches.

I will hold these follow-ups and rework and validate them against the
appropriate upstream baseline once the base charger driver is available.
Sorry for the noise.

Thanks,
River Zhou

