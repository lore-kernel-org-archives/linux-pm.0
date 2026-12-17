Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516560;
	b=rxBxkizgKgVAAY7m8r4r2G+y5deJnb5OVOL8ma1LQX2MioArR1Y6eqr0kIeMvksuXUuW
	 1kWOKQAe2QWFOR9WXNaWogv5GGMNA2LRGJw2VrPkVKYhArxpomZEj3mtbxmEiVuZw3sTw
	 23QyvU4e6zZmrEbjKI8PY1aU3rfOXY1QwnjDde5AypRqB4/fP2uv1xHpIf7rmM/jTC7gG
	 kVR6lL03EOyDqoIkPmHhiq/kXdU3dPoKVzjaIpwTK7wYSS9ysIlM1+ZvNEOWpaCPthFFC
	 VFuc+rzcq54x+x/26YVGUD4yqcK4IjZ+b+/Uc8pnNqXjjJoEEmIcztQIrvzPcntbS0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516560;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+7gBWX15ZGd64Kx2YDV7YVHGw3BkEnB8/+XauVpsNkI=;
	b=h78tCY0emysuoymN66DdKafUVmy3LI+IP09cXs6b0SO7qThe4PU1kpcaMSAB+9l0tFqL
	 xOT42ZjfyCUrKRnApH3umSUQAmoTXzAc7dj5ncPoM1rkn53FQLjlv+wzGKjr0r53U8gX1
	 +ODhtO/C5tPkVNAsjhqsYntnAz7nks3SK/dBc5PHSvCj7iSi++hQ8kQRNqIdS6lnpC6Sm
	 bynhhNDHvjaighdYkG3pRojchsh1UcJzUoha7ilViq7Kxrsrb8Pe2tmHFVZa+laMjOg0J
	 adt+GQoxWkA3TS+UfbSFM1Lw9o2cfnCEIJ3tsYaAYOAIIVReBwrW/8bPEJkZUuDemdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4Q0njbH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E91B606A31D;
	Thu, 17 Dec 2026 14:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4Q0njbH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4B521F01564;
	Thu, 17 Dec 2026 14:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516560;
	bh=+7gBWX15ZGd64Kx2YDV7YVHGw3BkEnB8/+XauVpsNkI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=c4Q0njbH1aB81r7yjRYGKMePmumvtb022Hw7u9Sf8buqNK/NPygV8SPTA7qSGtlNA
	 TchZM03Ifncy/4N6Cu4EhbX9YR84lLDROCyzXBgzJLzqx+/xLBz7fEZP6t9mWB794k
	 39EYOiLuRCxpJR0iDFWdzpKPMr3pI8/JJJMQLSCE+nA+ElNGArFShLtHk5Wf7XAYLL
	 sqTPWHAc4QLmXzGNMMQ0dccHQ2vzzS7aE8iNmT2Sq7/zLdMkqaiYmdYR7bF2ECxsa4
	 W8uZnE9BDFhfu3eVcJfdJk5xrfCkgxs+XIwQGNToMWgJ2iaQBSPO1irJkwC+MIxzd2
	 pLM/1VSKzm0Ww==
Message-ID: <156aecae-fb99-4957-bf6d-5ade40b02540@kernel.org>
Date: Thu, 17 Dec 2026 15:09:16 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: German Pacenza <germanp1982@gmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
 regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info>
 <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
 <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
 <56abfef7-b463-4800-97dc-f6f53204206c@kernel.org>
 <CAMkDn1=U0uMOODsjPz6q9rJUV1ezFtuvaBEpLbAGT2pyHYUNPQ@mail.gmail.com>
 <70034779-ba76-4797-ab19-aa464fed68f0@kernel.org>
 <CAMkDn1k+QuJqfoym+ySSrx3NzbVSOE_1WZh2RGQEv6XAFrqBYQ@mail.gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <CAMkDn1k+QuJqfoym+ySSrx3NzbVSOE_1WZh2RGQEv6XAFrqBYQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17-Dec-26 14:59, German Pacenza wrote:
>> I've attached a patch that should resolve this issue, can you please test it?
>> If all goes well I'll send it to the sound subsystem.
> 
> Installed on master, it fixed the issue. Thanks.

Thanks. I'll Cc you on the patch. Please add a Tested-by tag once you get it.

-- 
Kind regards,
Joshua Crofts
