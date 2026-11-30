Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028871;
	b=wR4SKdavAcb4svNGvbO6x57UtPLGULg6janq3cDro/rsB85whXwAPptEaIZZRcPw/y+o
	 lhhotu+99B/nx92NRpiGM7uLLToR9KhiOL5DfFcq0SOErXEcyOMjH0Kby3MBejQNoep4a
	 C+KGRJjmUS1kdM48ZdkmP3QlFlDLje7mXrt6tUs7b01yQpY9WcRhEDvfdVwXyreHZcdg+
	 xUDWk/h4rWX5wwVz2EBSMTrxnPdkZCIL8X6JRvtCY7KJ5DX3CKBrk97tcwpI5azoyzWdB
	 6CYPYssINBtKoaffKuxrTVnvrcahLtLJyFxpsGtxla3Zyp1XMO6dADB6YEsD+YhCtxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9A1azK0q1ntmcf2IrNOoHVq65X7Ea017jnv2oX2VpjQ=;
	b=HlgtUHVL2kNGkSv4QrJ7yFbE0y/GmzEpFekd79iiP4RgdzQgaqlTE9p4Vm+NWm0Y5AuO
	 0tCiYvWTYlmJ8+eo+Hqdt/EuupaJtk7J16ElfiBtncb3zG2M7xz6Ov/ukY4vp1gJHJ3qu
	 Lcf30gotjc7Yd3fS0EffIkEjRR00lTDZQR0cZpeLE4W6G96LCXUMAq3HeZ6XX5ht/diws
	 XCnNUP/4ukwPkOYaXLlDWfPtKz/cQ7VzoEopCZE5dmXtpFQ2o4ntLav0gb5K6ZQa7bRB0
	 89xfJjiwcNW2Uv+u+hBPvlmGYt/L9oIwWYuhU6y6oeN1N1ApYfnEi+mo+QsN1k+eDIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aNQfx1xN;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6E0606A681
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 08:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6E0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aNQfx1xN
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15dd124bbe7so16729151c88.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 00:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796028870; x=1796633670; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9A1azK0q1ntmcf2IrNOoHVq65X7Ea017jnv2oX2VpjQ=;
        b=aNQfx1xNOEE0l1KG/3BjKOZvph4t4tP2TUxYNPqscRw7NTqhavjGG8MnA+1HP/X/Mq
         1oN1TJ4gO0GA4eHiqYWAZXgra8gn2JcdBpp5RBgeK0hrwquGe1H5ZSHh031L0ePjztd8
         LFWYpYHF0OCzFW9qlI6KLoBOuWvzFqdQYo71Pae7/cooZya6OBqkqLe/+0Bcx9n5Rjla
         svaJJJDRhfQRYyR0gKPuKnM/ytykG44REcwwiLLpyEL6mLf/uXkzWZapsSyRp+4aDY2I
         K1Et8DLRPncKzd2iVjCyzVoPK2I93e/uCbQFZUATvj855NmBXTHn53bbEF3pls5HW1KJ
         vxuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028870; x=1796633670;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9A1azK0q1ntmcf2IrNOoHVq65X7Ea017jnv2oX2VpjQ=;
        b=yOW9BeWEutaaqj78upvJvEO7+5l/Kh16BnPcPSD5X49FTGC8tcTd+jQ5cmLrffx4Eh
         f63CwEni5FJCFFRmzYBqEWMTNXyuauVpRXL6Kxmi7k8VnoXfxq6Ug+Fw0P/i4+E69KHb
         M8+RqAmctqtFCY4NqirBMaGcxaMUyYEthcaCiow7QUmqoA3xtaqLWOjpkq7WjRVi2aaz
         A/i0O2GHnkxMgdH/rU7LoKnZxAgkZT4Y0V9hQZChgo7NybOD7onWtZy0YmXZ7jQBYQ86
         ib3Og9DPIhlYxN8FII8vFqbcu7bURP/+ax3TVtaq0Pp1QbEsF+SAoYM4dJz+tMdxKpv4
         10Yg==
X-Forwarded-Encrypted: i=1; AL+hErHcBjYFJdryzVwCFbhj5O0rHmHxLFHKOmvuoAhIpdmZ/Ye4yYOU8Y2YI2vryWF3z/FT7KwLW4jorQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z821BlnlqM+AsKGe25CnxbOzOTNdfa08W277yeHL4TiIKe+ziAw
	jmVZcUsT29bSuDuJpgg9H/HkYOZyITSVjcBZGa1YiySN9BKJGSZWvh54FSmA9JzKrME=
X-Gm-Gg: AZFdTZcjZSDUE11fkaCSXSPK5HWaEwzgAD0lJqCeLdnmDNfUCAhTqeVaB65sgTVaZZ8
	JCtCEqoFNvvK75GEsgEG3KdhNrl/GSdFcjl9f/pfsaE/2akLHqP/P/8WGmi8B7Hp+OZxHqj+TDY
	+Irk8P1BOCfDG23Zgmx0k8iLTLq41A8xLUcX2BPeKnIWbpi52mvZhnpZQxDeUBn2blM1XQSaTX5
	zrt/YTVnJ7RjG5PmWezijdkqq9qXIf9MFF7AaXWW2o/wbyyxy9jOrkEkbJYbgWF0l8mKxPbm1fV
	iOuXoce6gcHeyDBQ+1ryCSLueB1sshxvXhcApktZPOZQQTuHMSoKVLfk9sbdK1FFc9cnQsW6x5j
	oy+DdQLS7ddIP9t395RBBYw+bFoXRO1GudSOCy7/fedUhNIPPQwY7/a0ync3HsbVobCx4hRdlof
	Qm2LVQ3No5YR79oq1690k+CK5R3/G4Rj4ZWBO2+GMBM7tKfkGk6cE1fl+DlKON/3pQmuhV27/id
	lT+TuqGJbSPVyyWwXSRVQ8wBWO6ehcZniNpRIvu2S5sS2UuYscjnzbVmuxBLmTQLrW+zo3L3zA8
	I5Vnmc50gFU5Yw7dNaq2vVx9lujCb4FVCq/Hqfn3B4fwLmy949/F
X-Received: by 2002:a05:7301:f02:b0:384:ce59:5e21 with SMTP id 5a478bee46e88-3856f6503d8mr30801706eec.32.1796028869711;
        Mon, 30 Nov 2026 00:54:29 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm166247121eec.3.2026.11.30.00.54.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:54:28 -0800 (PST)
Date: Mon, 30 Nov 2026 14:24:26 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: rafael@kernel.org, krzk@kernel.org, peter.griffin@linaro.org,
	t.figa@samsung.com, kgene.kim@samsung.com, alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH 0/2] cpufreq: Add remove callbacks for s5pv210 and SPEAr
Message-ID: <aw05wvG--GElelL2@vireshk-B250M-D3H>
References: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>

On 27-11-26, 19:33, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Unregister the cpufreq driver when the S5PV210 and SPEAr platform
> devices are removed.
> 
> Tian Xuechen (2):
>   cpufreq: s5pv210: Add teardown and unwind probe failures
>   cpufreq: spear: Add a platform remove callback
> 
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5

Both the drivers can't be built as modules.. Remove path is unusable.

-- 
viresh
