Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858047;
	b=R1SgiGokMbQ4In9cwnsueUqyczeTvfBmrYN4z9x2/8e/gzziBQdiw97NJMb2a65nx+4g
	 5pLQTiEREmUmDo/N/QtYbka4+P1geCv9PhEEIlRc5sbO0mtF98vuOPPJgPO3McOxec6tY
	 4BuYLLcJU1W4JvEHo6UYO+RWnUaVDh0mnlPnVMSrX8LIh22vcO7OP09pJDwB0va7RW+yk
	 9QJhSbnh0ZicLgQ390vda6L90c/XhTWol/+ARjUnPMQMwWhaTZYXBjb4iuA2xaZ5HZ+zF
	 OFTZPmXmjqX2RZErx3ci55v1Gpy9pMNo2WGazcL6rUeT3d6XMcDATaLd6mRlyWlrx4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858047;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=kLfCdcyXjUurV5WnIcUTIGRY1sg+9PnbD0QpwY24PmI=;
	b=brq6QCSMsPrLxfzkBE9/FgbUnPEnp6dDAeIMQOL/3+oXQ+VIz/PflxpJmm/csj+yBEH7
	 Ap1FJ6zbKXXrUY3VFrkXcyXCwerBMPsRygcMFDkKa4HFuuE+xd6vx2dt8Vu5J7dXQYA+U
	 s9n8Sk7Zg/bYJCl10SqTAPEXqpP1PClApIBmDle3QPHyDsD57//1R/CnhHoudj/1YlXbR
	 aOCWDCSI1TuNYYGe8Ol6OKRTHjwJ86L3DF2qijIJnkXikDpLBQLozcOp9mv2led6uvVKc
	 hGmAZEx4Ue42lQfCJE9nQ/ptFV0kU8XV25wO9Y931nHBTv6yH1BkdEk3Q9+AYHT62/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KSXgUmt2;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4558B606A31A;
	Mon, 21 Dec 2026 13:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4558B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KSXgUmt2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858045;
	bh=GSmxrozhI75avmE0q6ABEXuHppkScmbM/y++AEAbPUU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KSXgUmt2Nv0S7s8g26t0XOnBwXBJ8UFVuecC8+GhUvFNaFbInPrIchZNi/gE85sJ8
	 wygpT6V7figGzKSQ82JXx5VASYOk4/DwT/pAvBlVUTfKGzI2Iu2iJWzzkVwps0Z1PV
	 erkHKwnO/BnAKMS2R2x6MYrrcAiZv60L4zSGuOjuT8QA21Us5Qq0PAumYx0INVdATr
	 tlxUdVjKTwRzgzybTaGC7vNsy4tJQeF8HOKNnCFZDTSpiKpw4W84kKxxhxPqknZIn7
	 ZBZu+ibTpzCKZmWXPge6JZBRY2BRD863wk2Rp+YjwRYUmM/A+wPCv4/Lkyo+S4VOAU
	 VJsPs35aLfOwQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2A7FD17E0DBE;
	Mon, 21 Dec 2026 14:00:45 +0100 (CET)
Message-ID: <fd3736e2-e4a6-4b12-99f9-fec463a01c3e@collabora.com>
Date: Mon, 21 Dec 2026 14:00:44 +0100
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
Subject: Re: [PATCH v2 4/5] dt-bindings: thermal: mediatek,thermal: Add MT6797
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
 <20261221-mt6797-thermal-support-v2-4-3ba853f2f264@protonmail.ch>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261221-mt6797-thermal-support-v2-4-3ba853f2f264@protonmail.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 13:13, Ben Grisdale via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the mt6797 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

