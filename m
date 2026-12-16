Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464954;
	b=GUXAvAmJYAI10PhVFY07GCD+bqG/Zr43Kh/NO5OZmkECN5bRCF4Pxctzwi1RleTGS+tI
	 yLa+lNsZ65UoDno2PWKLt/qkgEMWADiQfrFzPaYjO4Y6plywsahm5zP6v2e1CWOnUQd71
	 +lV40CpALFVFB281FtoxEr33KFwT0hp5TMBRfYNND94XdEkv4iOicCBKC/JF8vJ5AR8N8
	 U+JWKvMTRmXWCxrOmVJJ7svs7/Z7HmsmnvLSD/IbhKuAl2cqDZ8QeJb477BMkQD/F3VGr
	 REwyaqTESDsS1tZNhIOBNCNpqW5R9SntrxL2bamO0fCUV4Ede/g7wXc8lcAccriGxMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464954;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=bu391wIf6yDBjg0Ms0bRMcW7PYcxAyAQpM3jHRMcihE=;
	b=SNJb1G+anzDDGnuWKnxfIWy/SbLhZ/PZSe/EByhJhbjNNxkiD2Su+RJPCVOeqiVWkuoF
	 doxPcjPG9kZO2jrr5xzyzt+i4ELPUif3+8lzsDnppg6Sv0yFZSZF41nw0y9EUoNn6jhiC
	 jWmuLgIseAlTD187W5/R9PW6TfiPEL1lb3ytKgzT1v7xxRgDWUh0Ic4FZvsrUF1KSN+sl
	 Fre4W13am5CfV2bSceAVNUgneDARllfSlCMmWT6MAN/ILMxT0mYkORHt51oMpuIxeQWQM
	 iGQWCoR3X3mlXPsbh8Ss+p2qg0JIreL8oh+KrXMgdMgd1uBaLu/ZwMwdXCpx90OZ+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H4vYD1d9;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB6A606A321;
	Wed, 16 Dec 2026 23:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB6A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H4vYD1d9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=bu391wIf6yDBjg0Ms0bRMcW7PYcxAyAQpM3jHRMcihE=; b=H4vYD1d9VntK+Pcsbk3RfGpq1I
	pSnCQS59qUQq6A63WzZcefJ6vAYg0MdDhPuDPnHah9U/2lA1x2jPAYZZjhyWh3sinMcAeqTSS0ZYL
	UVZo3Z8rP/kr08Xabv5C6b1lw1zXh7H4LEZZoLqubmXqtfVxLKCvR99h+1N1TAhqh6boJmwdbUtNT
	TNYfNFRKSxLewSa/XNmq8zCq7ZpKl48787z3ssi6sGTyPHMo0pCO5kmhUu8oPlcPKeu3ZfSGUZ8A1
	WctcEvMBhEuhEi0dicJwiYqtkR//Fqn4ewovVn/OySdM320AhU3xaPJB8xj3zOzMFtKOSCxWRR2vt
	LWNg7aOw==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdyjK-0000000FLdd-1O3u;
	Wed, 16 Dec 2026 23:48:18 +0000
Message-ID: <5f040aff-41e0-41e0-a763-b30098cdea75@infradead.org>
Date: Wed, 16 Dec 2026 15:48:17 -0800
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
Subject: Re: [PATCH 6/7] tools/thermal: Add interactive acerhdf hardware test
To: Peter Kaestle <peter@piie.net>, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org, rafael@kernel.org,
 daniel.lezcano@kernel.org, rui.zhang@intel.com, lukasz.luba@arm.com,
 linux-pm@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 linux-doc@vger.kernel.org
References: <20261216222238.58175-1-peter@piie.net>
 <20261216222238.58175-7-peter@piie.net>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261216222238.58175-7-peter@piie.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 2:22 PM, Peter Kaestle wrote:
> Exercise acerhdf fan thresholds, mode switching, and suspend and resume
> on an Acer Aspire One AOA110. Log thermal readings and cooling states
> and prompt the operator to report whether the fan is audible.
> 
> Document how to run the test with a matching kernel and module.
> 
> Assisted-by: Codex (gpt-6.2-sol)
> Signed-off-by: Peter Kaestle <peter@piie.net>
> ---
>  Documentation/admin-guide/thermal/acerhdf.rst |  93 +++
>  Documentation/admin-guide/thermal/index.rst   |   1 +
>  MAINTAINERS                                   |   2 +
>  tools/thermal/acerhdf/aoa110-test.sh          | 633 ++++++++++++++++++
>  4 files changed, 729 insertions(+)
>  create mode 100644 Documentation/admin-guide/thermal/acerhdf.rst
>  create mode 100755 tools/thermal/acerhdf/aoa110-test.sh
> 
> diff --git a/Documentation/admin-guide/thermal/acerhdf.rst b/Documentation/admin-guide/thermal/acerhdf.rst
> new file mode 100644
> index 000000000000..d9041317c99e
> --- /dev/null
> +++ b/Documentation/admin-guide/thermal/acerhdf.rst
> @@ -0,0 +1,93 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +Acer Aspire One fan control
> +==========================

docs build warning:

Documentation/admin-guide/thermal/acerhdf.rst:4: WARNING: Title underline too short.

Acer Aspire One fan control
========================== [docutils]



-- 
~Randy

