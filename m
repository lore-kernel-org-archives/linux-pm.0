Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814684;
	b=CG4hnyJud4/SNV/5ll9LQM90R2XnPeDBKDhIvXgYXkpYZ9RnOJ5A9Z76XfsFLchFvMW4
	 AuGVWui+LcinVKbVe0F1XNKUd71D7zW/UxXzMKIpDufvS3Az3U3E6w5MeU2mmfozlM2uB
	 XbmvMSm/f6uAoQp5VdFZuSyMW22vCThUNmV0wHOy+ilV2uf9MsiPDzBPXSgVXMAC9yoVJ
	 tdHF22nF8NYJmb6sh6wJEfpaDBAF3Q3wz+2ajeag8+lD/ZfQD1b58za3PrcTrUmORinsD
	 PW0LR+omLVfxmdu37L6IPJp5omcpbsKDRMkC+/julnBYoeZVo45GJISk+ZG+cmLEs+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814684;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=2P5vnDcbK9CnqY0IUBQJY1Zi3hO0obprg5OwH8sskko=;
	b=WtEpk0L2afoRBqq5VxGPrgK3PURF0WW3x7R22H2F8gG8nEpg3mpGEiV+kjGeJgjQbmzd
	 9ACaJmGwKESGzjN7AexEXg862wF/1cIRG3o2BSL0QTqa6R82shPdMwv1s2NOL5T0OKS9p
	 Plg/oH1o7tzddQWvcs7iXpFXNyqccYIMEzBSAvS2JDxORoQu2LoepaM2mIS9debtOw3DD
	 14bHnirCWMB3p5offFpqPCjL3yZBSnSmxhoap3vzwqrjzUFf35oSYPYBITutlKoruWFX/
	 vGpXaE1iiwT1ofkMwjcUfSBMbjq67DkBw3oEEtfCfIIez1uau5JX1YWK4FSmsRo+mAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=s5bhEnYd;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F287A606A32D
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 11:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F287A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=s5bhEnYd
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209111114euoutp0237bb92404e24e854012eeec524be4938~vkW0_jjQq3212532125euoutp02E
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 11:11:14 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209111114euoutp0237bb92404e24e854012eeec524be4938~vkW0_jjQq3212532125euoutp02E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796814674;
	bh=2P5vnDcbK9CnqY0IUBQJY1Zi3hO0obprg5OwH8sskko=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=s5bhEnYd3lLnHsYOTz5MlNji5gpWWpFAvHPuZQZ2+Wx2FG4WAhkYzPBykG4n/LK/E
	 rMohIixKfowIn/2QI2fytKj7OZVNMC03SFYgCghVTP7pWyOKvNQrtcdYmM67mefCgr
	 ByDtGG+RMCdgZme7uTKT29vV2w2SHjyCK3+A//Ro=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209111113eucas1p207888907bf05596c6ab6ff483431294b~vkW0Rc8E30180401804eucas1p2x;
	Wed,  9 Dec 2026 11:11:13 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209111112eusmtip22c2f16b24723debab60c50a33c36860c~vkWzMfroU0212802128eusmtip2g;
	Wed,  9 Dec 2026 11:11:12 +0000 (GMT)
Message-ID: <ad68f24a-6708-46d5-9ac6-976780b0b286@samsung.com>
Date: Wed, 9 Dec 2026 12:11:12 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH v3 1/4] ARM: exynos: Exit coherency before powering down
 CPU1 in coupled AFTR
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, Peter
	Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>, "Rafael J. Wysocki"
	<rafael@kernel.org>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, Ingo
	Molnar <mingo@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, Ulf
	Hansson <ulfh@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <179680977840.66300.11775802871457648715.b4-review@b4>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261209111113eucas1p207888907bf05596c6ab6ff483431294b
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013
X-EPHeader: CA
X-CMS-RootMailID: 20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013
References: <20261204111722.1354682-1-m.szyprowski@samsung.com>
	<CGME20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013@eucas1p2.samsung.com>
	<20261204111722.1354682-2-m.szyprowski@samsung.com>
	<179680977840.66300.11775802871457648715.b4-review@b4>

On 09.12.2026 10:49, Krzysztof Kozlowski wrote:
>>  static int exynos_wfi_finisher(unsigned long flags)
>>  {
>> +	unsigned int v;
>> +
>> +	/*
>> +	 * Disable D-cache and exit coherency before powering down, otherwise
>> +	 * dirty cache lines migrated from the other cpu might get lost.
>> +	 */
>>  	if (soc_is_exynos3250())
>> -		flush_cache_all();
>> -	cpu_do_idle();
>> +		v7_exit_coherency_flush(all);
>> +	else
>> +		v7_exit_coherency_flush(louis);
>> +
>> +	/*
>> +	 * No memory access is allowed until the D-cache is enabled again,
>> +	 * so don't use cpu_do_idle(), which goes through cpu_vtable on
>> +	 * CONFIG_BIG_LITTLE kernels.
>> +	 */
>> +	wfi();
> Hey Marek,
>
> Did you have time to look at Sashiko reports:
> https://protect2.fireeye.com/v1/url?k=497514ff-289c3989-49749fb0-000babff9879-68aeaca482b7b6e8&q=1&e=d8ca6a4a-bae7-477b-805c-6e2c3c5e5ef0&u=https%3A%2F%2Fsashiko.dev%2F%23%2Fmessage%2F20261204111722.1354682-2-m.szyprowski%40samsung.com
> ?
>
> The one here - "Can compiler instrumentation insert memory accesses
> between..." looks like pre-existing issue, right?
Yes, this is preexisting issue, also present in exynos hotplug and mcpm code
paths. I will fix the part related to cpuidle in v4 and send separate patchet
fixing the remaining paths.

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

