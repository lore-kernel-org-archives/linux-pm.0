Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858072;
	b=WSnYsZxeXSE61XsjUbmOoS486N0yNWuCmDyUXc2l7/P5cZihUTl/OSuIaBdA9EQdMfLd
	 ee0hkm6ed2Vdq3ts08jMq4a0Y/sH1zHmP6QYRYn4yYo6wTVBrEHzXYd0AyIGn8PRu6md7
	 d/6gHyGFkC5Soef1ACRQmgTpBRHU0RPPPvk+4m1eSSvVhY0kB5ecd2JjMFahGe1U0tpmo
	 9EOOxMCuFyphWKtWK8D2BCNLrU8r4L1s/KF/ertAWYUJ7gbZR6DNJsgQj4qQIkyozuvu7
	 Iozlm5rNQD0Oi5Eaft/FDr8YAc2OIZ51x+tn/Q0NngXk2wVJ5jb2fry3KfEIXHaXNOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858072;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BWIfVyevaUPtegndWnMkDemhm9OfcCDM4S5ST1FAHXE=;
	b=e02xQsC3/e6uXKgXIv/TfIfVdQk7ax5HVUP1H+4AJlG/PtDeXanixraS6MArErmAbUPT
	 pS3fupKwK5E5y9ekvAabTR67sycNZpf339aNWsOl1W71fQwm/FU3FFKskrG+OlPmhVOhL
	 3EttOXKc4Aq1z+0JffeietTSS+dFXKBM5UVor3tXNsx/UyXTeM4kYqrl1I83N50jmcakc
	 2GznElDhClhI97O+Ko7MwqkWupvGuc7ecD/Q4QJ934nK6RVrQ0oibgNkeH6+0Z7qB01M1
	 q1Fw12bMJu5qsC8Oa6+ggJamd3McINujdMHSE48XY79DnEF/bUQBx84aB7gdFqysxiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=I4IUpvNa;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE54606A31A;
	Mon, 21 Dec 2026 13:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=I4IUpvNa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858070;
	bh=KWRJma+d3PfeZ2Ybn+UflqLfHv5MmO5YhsSwbat8mtg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=I4IUpvNawWb1a2STo1XP8qaYhg8AAQe319d3WtyYfBL615dmRQGvCheOSB+acfacs
	 PNBaW5hPIOk0BaxrYkCGFe2H7NYDaAhgJXCotLlkvV3SfDFbObkEkzUpzz8ulrRBcN
	 A8WnONC87sYUJnZuG/9s1LeZTVyKyQ75Csr2+55oDmTyheVhddkW3gez5Q3Byz4PHe
	 GsMjqJn6uQ1jTVntYuuOHJENEAqU+Kax1k/u11ekdd7FGBOjJwK8IPq/+4UXIrwcqb
	 o24/X9vlxryiJq/EKNpv22jJX5h97iTPyjMG1ISGAyKmUGRwCnUqEluUjpB/lrFAvz
	 urZkjw+t2ZWTA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E558217E0DBE;
	Mon, 21 Dec 2026 14:01:09 +0100 (CET)
Message-ID: <3c69d4d4-d343-40f8-9931-b5459e775993@collabora.com>
Date: Mon, 21 Dec 2026 14:01:09 +0100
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
Subject: Re: [PATCH v2 5/5] thermal/drivers/mediatek: Add MT6797 support
To: bengris32@protonmail.ch, "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Matthias Brugger
 <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
 <20261221-mt6797-thermal-support-v2-5-3ba853f2f264@protonmail.ch>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261221-mt6797-thermal-support-v2-5-3ba853f2f264@protonmail.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 13:13, Ben Grisdale via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> The mt6797 includes 4 thermal sensors for CPU, GPU, CCI and overall SoC
> temperature measurements and uses v1.5 formula for temperature
> conversion.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> [bengris32: set msr_sample to TEMP_MSRCTL0_2_OF_4_SAMPLES]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

