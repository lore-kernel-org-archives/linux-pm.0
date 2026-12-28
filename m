Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462342;
	b=jqDBxT1rmAWUAwMvcR4oiIOZa9UtsBWi2vGTBNqvS5DtB4in1Y5qO9/4JkXP/ZTi944c
	 ANIOuvyeQlT2THJa8QNYPJZ//QLPhN3yxC4LI6OQGxBLphd48cd34/xzNwjeeowKh5fqW
	 LtNd9Kyiz6sKlzR9c7N4JwGfcnou9wZihadfBQZscjthRZCbZgdwzN+p3aHREsmkW+ATr
	 wJunh4xwz7KBtS9xolb0tV9N3qt06PX+5HOyFQ77xXNYChTVSHa/u6OkUTcAYZ6D/bdWL
	 pvnXyQKNJtcL1l1GywPUQcr1E6PvXoxWWOSWhAsy/4F+b+EFzdnGFkJPi0b/5fMYoxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462342;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=kdKTSvo7Y/GLhCVOEErAxWsH2lhceTOrsSyAar7hcLA=;
	b=AkF1kKpjJu4Gxppb4r2LGuoYf1N41+oh/kG3pYLaltXlYA2dSDZ+ba8VmYWViNUxHyEk
	 jNB9G9US6Wq0yn/YWKmusrsh4OG6SsfXBUU70vNjjumpz6XQhCfkYnRlq/k03THTU3E5k
	 oRVeijQjIRjH13tyxr7/LMJITvpbCLcO3jO5NvnMGFbwNJNVV5KfWhetYgPFNuEPG4UZU
	 a9qiFE9Mg4C3vMU1M5kYW1BYCCnLEd+WNVsysjjXBxONjgQ59jd5PHbcIanelOQxijtxF
	 UKoKWmDsIqUEiWwDJ8t3nUX26SSAPjIXHN/bWKKkwEUmmKCAhbtvM4X6P1i17TgUvFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YAWeNZ4O;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3CE606A31F;
	Mon, 28 Dec 2026 12:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YAWeNZ4O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=kdKTSvo7Y/GLhCVOEErAxWsH2lhceTOrsSyAar7hcLA=;
	b=YAWeNZ4OSeKJ0xlRL6SJcfnAQQykMAP6f4u/b/2T64E1HYCMuhD4E3zzdSPIb1
	1I4BhcUM5PIjl/akm0wmTSaKvZsURdpVjeQrvMtGhBplY9i9RHroTp9PBC8pXBSs
	Zln6BQM+1l46L3sedUbibvyaIW9tyFOGiMsovfX/KqIFA=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgB3_+ZuWzJrpanDMw--.55629S2;
	Mon, 28 Dec 2026 20:51:58 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: sre@kernel.org
Cc: pali@kernel.org,
	casey.connolly@linaro.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] power: supply: gauge voltage and SMB5 support
Date: Mon, 28 Dec 2026 20:51:49 +0800
Message-ID: <river-05-power-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PCgvCgB3_+ZuWzJrpanDMw--.55629S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU489NDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w5ZXWsyW269RAAA30

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

power: supply: gauge voltage and SMB5 support

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

