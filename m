Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631377;
	b=l3zlLOkvpK1JgdpHhqfo8GyT39CABKuvb4Zbl+IKUMNpApIvEmGKZxWiaUjmPcU7ZOfP
	 2hXOmPz6QQ5JpqJPG4fxE102N+H58gqzuZUwKzNpjicOmsSNIK/V6o1diNRKs/JF/7nsS
	 szvJCoyeO5KLpOTZn8ILg5Ef29H+CKwNw8wXaDqe/zDfY1lkcS1LjztGYhSZ0HkpaAeTo
	 NiO4nA2viMpd4PkifZgePT9dxsow/HcMhAJUuiRzwB3Fa9XV2mdMXK9G+WSgwB2+aR4fp
	 0DbqP6geDE5+JcWPEf9+9+k1TOT0QKZ0nFgTgXWu1oBRFIASNDESsjx1chHtQrL7sXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cu8uZypWBK9PIau5/rVakp/htdS0BK1W/orKLCkrxEk=;
	b=Y9xO8oqP6OOKC146ZqcadcZk42nDgASF7naTO4LsisV1B1g0GPTjtUolIH6lJAIrN6qJ
	 4mCKWLjYinqOG2MUveM9aM2nzL6WjVKKZ4Sqt7XNHEWcTD48Juo4FzL/yS/H8qofOiwV7
	 lDtSkODbL3XK8gTYTGE/gp9NB+KdwBGUuw3Coc2CdFTcRiNGUgpk4ZKDko8PGVvM9LbMm
	 scFRngDPvFdasdmiYztkH7VzXH7SABC2A1iGCocbvTYqk3oyCIJfvU9zKciBL+HzYhZDR
	 yxNES94xSfJFn383nUkz0GL90yWOSI6gSqM+hNjTJeCSOebagvEaX0wXKiNohKWsdNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z+7Sx+pZ;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA147606A32D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 08:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA147606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z+7Sx+pZ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so3500694c88.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 00:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796631376; x=1797236176; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cu8uZypWBK9PIau5/rVakp/htdS0BK1W/orKLCkrxEk=;
        b=Z+7Sx+pZyKZdj0QMrkY54UErMl0qo76wadIHBQSGWWDVmuobIr9P7p4c51EhmVwcF6
         Bvoi+Kr+JtPeJuHHojO6D/FqMX0QTZ5gh1c4cWodp6h3dP5xQlmtY48U3ALthVSLrGkN
         4Qr6p1ujtZocTBP78UuFclq0MdTt/YL8w7JcHgoqfQzeX1hU4mIsc6RHh0d4dW7A4PQA
         9zi55r7hjEsp9j2IC8Zpm3KjHiE+PczesFMW9OxU2m7aefwMktTl4aZ1afADgHWaKWQD
         O8q9XrPDxl4xcSmuO/nhSItHwvMs8Wzj7kkAw1M7chk5F/yqEQFqwyHRMAxaqHMCijCM
         UysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631376; x=1797236176;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cu8uZypWBK9PIau5/rVakp/htdS0BK1W/orKLCkrxEk=;
        b=iiiyE9TP+thUuRAfwGOh7X//Owbe6R5O7n8lxvjdcLFK07iV5bn8KIImM0rgfpYAsm
         QZwesTK5v7MfU2M/NaWlQSp0KvSDS1T7RekC71IgIRFZijhxdtFCON7uUH7cFJruQgRs
         CWwwZz6e58XHCVZe8LhL3cotH41SpCdZkXV7zHaJpvMgSMW34Ab1D/0eX+Mj0WDsom8G
         t1rcqzouGGAHy7KZ6Jm0CWwsMUijH/j6Sio7ZCfUvHcb7CoWpLc/EKujnTik/ki7zf9H
         rohmzGOveKIT7JSAvq3VGmZeBJlQ2mdO1vX8gPDXKlaLClv8uUPy3MlFqHEKRpohiYG/
         CkjA==
X-Forwarded-Encrypted: i=1; AL+hErG60H87A+Kq1XIwueKHxR2Ik+b4GxICUFobaT3tqT7cOFo7OG6lu3nVkGjOaqFppCeowy6KZLyNCg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/BXReiAcN44DgN8vvttfsK5oszJNo7/QfFoay5wdQnBQRHCGyg
	bHqyRlj6bPIPC9xec/F95/qDw8SIKYRavN/LYkPF/D0I6b+93lfNErSZCwU6TyeeFEg=
X-Gm-Gg: AZFdTZf+Xh4ObVrRuUiC1lesRSkSt/nw5koHaKREV8R/zV8p/9MRbboZUGiuy0J/eBQ
	44stj5oJJTjq7lu3gWl7MgEQvmIces6ScgYERp44uO9WHXqS1Oz4oX9+fDEv8oYH6c+b2ADTs6I
	lgVODBbaqDOBUuhL54vbRl6dUuebjij1p+crUY45lkmXy2g9OEocuwOQ9Lrlzu8hJKV2NxCQOg7
	FMl5spxKznwhj+J1AXZLAMVkwH0aTN7rH25gaMDadG4oUF6pjZ1CtLVDESHDcA5cmvCBKmGPXX5
	iYZVPz6PbLbZxCST1/3m0B/F3sJw2cMu/jGNSDHobgJO3l38uj3UhAQB7nMeMDXDAY6nNhDPSZ4
	NBDVsCia2IkM2CUtEP/gQKymGhh8ApciWl7K3HeLWfeKjsYnc1A+hZpMn9nFaEjhBImmlVynPZP
	/s64aJBRPSJH7inyC2FhtKJXcu0W6AVsfleD8kkqVHMtHa0EMW/Wxp+XMHthxTB8hxVcwjYMGxD
	/GT4MIOEu+VUhZYy2QQnij0JHPka/AzW7Pzj7aqMcagqIkhsQgM0P/m5J4QTifV7vOeApfEiQnE
	X0tO3vDOimuj85n9Ox9108zjKVxU
X-Received: by 2002:a05:701b:4589:b0:1b5:9075:232d with SMTP id a92af1059eb24-1b5d7114b45mr9390415c88.29.1796631375405;
        Mon, 07 Dec 2026 00:16:15 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm34010189c88.4.2026.12.07.00.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:16:14 -0800 (PST)
Date: Mon, 7 Dec 2026 13:46:11 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Ziheng Wei <zihengw03@163.com>, Viresh Kumar <vireshk@kernel.org>,
	Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] OPP: unlink opp_table from lazy_opp_tables before
 freeing required_opp_tables
Message-ID: <axZrS34NkK7YzeCd@vireshk-B250M-D3H>
References: <20261204031243.1758640-1-zihengw03@163.com>
 <3cefbe62-9b95-475c-bb90-93c2f23238f4@oss.qualcomm.com>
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
In-Reply-To: <3cefbe62-9b95-475c-bb90-93c2f23238f4@oss.qualcomm.com>

On 07-12-26, 12:36, Zhongqiu Han wrote:
> On 12/4/2026 11:12 AM, Ziheng Wei wrote:
> > In _opp_table_free_required_tables(), required_opp_tables is freed and
> > cleared before taking opp_table_lock and removing opp_table from
> > lazy_opp_tables. A concurrent lazy_link_required_opp_table() holding
> > opp_table_lock can still find opp_table on lazy_opp_tables and read or
> > write the freed required_opp_tables array (use-after-free).
> > 
> > Unlink opp_table->lazy under opp_table_lock before dropping references
> > and freeing required_opp_tables. Release opp_table_lock before calling
> > dev_pm_opp_put_opp_table() to avoid recursive locking.
> > 
> > Found by LLM-assisted static analysis. Compile-tested on x86_64.
> > 
> > Fixes: 7eba0c7641b0 ("opp: Allow lazy-linking of required-opps")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ziheng Wei <zihengw03@163.com>
> 
> 
> I reproduced the UAF on QEMU (KASAN enabled) by adding
> a delay around the kfree(). It goes away with this patch applied.
> 
> AFAIK, The same window can also:
> 
>  - leak a reference, if the required table is linked after the put loop
>    but before the kfree();
>  - hit a NULL pointer dereference, as the count and the array pointer
>    are cleared without the lock, so a reader can see the old count and
>    then the NULL array.
> 
> This patch fixes both too.
> 
> 
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Applied. Thanks.

-- 
viresh
