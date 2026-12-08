Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722954;
	b=TBupdgOy+oxrgat/PIQfg31MsLCqku1dMNfp3OERS2Nr41j1QGFpa8ow6E5xr6yNC2XY
	 Wk3PgkG+QRmJHR/1am68Oy1mwq8QwWZucIbnLGVXEEvOJ2hx7sR5FWNiK6P2uJCKVtNJv
	 5Jek3XxVfw5Z4WsAQws68cOgnBeSR77clxDxNT4w7LYIW8V6M51KWfRNU4O8h3KqJTxUM
	 G4pC/M3r0S9ST2tFkZPpIxsVbfrMIOJ+Zyb2j2h9RfNTUPqKgaj1mz5xHenkmNCGoLAT9
	 SGwVI+pn6Nl5AJ4beSPXYVbu2P7Nkfb/RIaNTgW3LZaVmYKMJbWOeDgNARqWPZ9XuaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722954;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DufP3BXeO6btN/nDfuvKe3mQMm9tXn/KZ4sloEzhV0I=;
	b=zqBtX5Furmhdt2DyzhTrA/criTJI5N3KvBnZQT8kbptnLuXFEl4qrP3qfxCZ2Mrix1ki
	 toy5FbTTYo6XFanfwMXvGLgZVNYm0WpIAPXwGub1e/Pv8bp91bsILmdU0ixKicluyXdXF
	 nLyarHy4yAwJv9JqXuhm4PC8vxif0fSr1duXMYkdo1U1pGWDXtlPcmjd9gHvnZzjfL3wM
	 ak3i3Bsu47PoPDbwKQ3feIblfIEES0vaGdzNMG6FMjPz/t8TkZ8cq59deuleSM8R3ZYDm
	 kKTe/6Sh+hsnLRdiW0arjZ4h7vcIun2gqaQGR2VYE8NocMzIb/bovd8Aaz98DY7ZK9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="VGOP86/Q";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pxTTT7No;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235F4606A32D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 09:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 235F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VGOP86/Q;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pxTTT7No
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796722952;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DufP3BXeO6btN/nDfuvKe3mQMm9tXn/KZ4sloEzhV0I=;
	b=VGOP86/QKFs7+llJ3NV+mqdnRHb5wWOfcgkdONC2sNaXEpQ4q1ZlERRLlghOv2NrqjHZQZ
	1Su34mzwLU+DqlNbVxRy6unD0r1H4hJAiVP9F0dQdB+4WaNBL05v3An7JUR5aRK2W+FhgJ
	XCGH5AiKpPZLekESOFqhLT9lOluEA+A=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-173-Itq0J7tgPA6jXOD3svY8eA-1; Tue, 8 Dec 2026 09:42:31 +0000
X-MC-Unique: Itq0J7tgPA6jXOD3svY8eA-1
X-Mimecast-MFC-AGG-ID: Itq0J7tgPA6jXOD3svY8eA_1796722950
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso41186325e9.3
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 01:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796722950; x=1797327750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DufP3BXeO6btN/nDfuvKe3mQMm9tXn/KZ4sloEzhV0I=;
        b=pxTTT7No3spA1V/bMHCBuBdDbJhPkoDz2d+rySM59V4DVh/iJWhp5fQX/YZA/iz8sc
         SkgoKMifqFqlC4YofO9lRoTO+Xzv+EGM2fht1yXvPLGRIYabO3c/33YliY6hc87r87cL
         7DSpsSI17ahsA50b2LmTLh7q1MIHurQ+l7E0ctBUge7qIukAWWJJT5ng3dY1cOvutEbM
         9iwOKg3eNWk8RWRbQYQxZr1YHu0WtkjlBvh/M8JVd47E41PZlbdzXexDJhdDUrnapoDX
         Iy1WgITMDnT9WkNbzm5lGMi+lKoTvkMHzE7WvFAG3OhX+ixepskxWNvSob7K9jSrzxxK
         prNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722950; x=1797327750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DufP3BXeO6btN/nDfuvKe3mQMm9tXn/KZ4sloEzhV0I=;
        b=AytiM1ufZ9tQ2w7P4PCiGO1+vUUzM3uycO4VTtEN39N8SmoXiCfi6PEWMp2MN5huL5
         vOidfcA5vzbXl11aUbLYCnjclZSHpHstXxxMGbsTeoL8N3ym84cM87R/T1gYbq8/HhXk
         cTdA8B+e2tRGUc7xgmOCK9vDAe0nbDHp6p8V/LZYWmM9oox5ybomBXnWKa0eVhOSJoeU
         2p4wlo9gOY4dFe3ZZUzJhk80+KZpwvhrv95mH9BkHcI1SdUrIacz9paSqAxT7KpQuAC6
         KMFcm+S1YsGikqfaa/EERZAvVbIDYZNqwtRN18rJ511YHFtBhSccqyw2dFrU5Ik+g98/
         Xw3Q==
X-Forwarded-Encrypted: i=1; AL+hErHLPAgsaIDQOGD99PoE/m4/MWUoParJXLKZli4gyPaBfTNffU5nPqhMDAXG3o8TcXzfqNgEKJsX5Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9kLdF3nlrqWcUUuHvJo2mMiBcU6v627suRR0KuUOQ6A0oiqCrt
	PGXli3x8augK+oD5B50EA1Vjx1cTV6qWPqEtRIFW/NT/2xGO7Mff7vZH3giPYzGUqdBitTS14+C
	ncaPuOMnwvX1KpM2x60RqQq8R3ll3WvOxabIad1CCqppPvtu5GhVD7/wie1gZ
X-Gm-Gg: AZFdTZf2n4UMpYSOlepzFBuZLSdkKnJ0conDhMJFoBDSwufgPuN/jp0NP2reRCXb9Gv
	mqHdB7JpT6pGRYgsBoLIL1SNZbkYoBACVzu9u9EiZ1eMnLgUMaxIr9iJr1TwWiNlpJqcKCISbL2
	XlX6UQo/lbMYryWGh6F/OCArWJLr6CsYj49G56tEGJGl2SAGrYl+9bSf/FNFvru0/+i8P37WN4E
	eVzTQodDTNSVaErVdNpqA9+k+avgHFcT+wyus9xqv4kQCQadSuSaUUjbeF897dcQeQwNTtghegD
	pbIgTF4QwMBBjM6u1IUFYTEPhnptQM1ldGer1SgNrCtLWJGMgV0VPQCvqf3rWn+geB9KnxYKas5
	wfKgXUrg5AyFkNhJW/k9WHDPlxrLCV30a3bIKaTANPKXhwZBd9va9f9jVFDYhplBKJWF0VJiBOq
	rBwyz8NiLSbMUX+AkI35CzroD6uoCHOdb4R1D41qU4jkk=
X-Received: by 2002:a05:600c:a49:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bbeb8bf498mr254454885e9.11.1796722949803;
        Tue, 08 Dec 2026 01:42:29 -0800 (PST)
X-Received: by 2002:a05:600c:a49:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bbeb8bf498mr254454535e9.11.1796722949338;
        Tue, 08 Dec 2026 01:42:29 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30220sm58757625e9.7.2026.12.08.01.42.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:42:28 -0800 (PST)
Message-ID: <c43677b0-2e38-4e4b-a4d4-c089cddfb5e5@redhat.com>
Date: Tue, 8 Dec 2026 10:42:27 +0100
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
Subject: Re: [PATCH net-next 1/2] r8169: hold runtime PM reference while link
 is up
To: Brian Norris <briannorris@chromium.org>,
 Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com,
 Andrew Lunn <andrew+netdev@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>, netdev@vger.kernel.org,
 Jakub Kicinski <kuba@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Eric Dumazet <edumazet@kernel.org>, linux-pm@vger.kernel.org,
 Javen Xu <javen_xu@realsil.com.cn>, "Rafael J. Wysocki" <rafael@kernel.org>
References: <20261201115920.net-next.1.Idb20d02896f15f4a79b68a9fee4f3bed1ea49543@changeid>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261201115920.net-next.1.Idb20d02896f15f4a79b68a9fee4f3bed1ea49543@changeid>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 20:59, Brian Norris wrote:
> Commit 8a3c76523e44 ("r8169: add support for phylink") moved link
> handling from phylib to phylink. Unlike phylib, which calls
> netif_carrier_on() before adjust_link(), phylink_link_up() calls
> .mac_link_up() before netif_carrier_on(). This can cause problems in the
> following scenario:
> 
> 1) phylink_link_up() -> rtl_mac_link_up() -> pm_request_resume()
>     (no runtime PM reference held)
> 
> 2) rpm_resume() may immediately queue an idle notification
> 
> 3) rtl8169_runtime_idle() observes !netif_carrier_ok() and schedules a
>     suspend for 10 seconds later
> 
> 4) phylink_link_up() calls netif_carrier_on(), too late
>     (note: #3 and #4 race, as the rpm_idle() behavior here is async)
> 
> 5) step 3 + 10 seconds: rpm_suspend() -> rtl8169_runtime_suspend()
>     suspends an active link
> 
> This whole construct relies on carefully written
> .runtime_{idle,suspend}() callbacks. It's better to maintain runtime PM
> reference counts if we can manage it. Phylink guarantees balanced
> .mac_link_up()/.mac_link_down() pairing, including via phylink_stop() on
> close, so they are an appropriate place for reference counts.
> 
> Use the asynchronous get/put helpers rather than the synchronous
> variants to avoid lock-ordering deadlocks with rtnl_lock() taken in
> rtl8169_runtime_suspend(). This imitates pre-commit-8a3c76523e44
> behavior, where rtl8169_runtime_suspend() was never invoked
> synchronously.
> 
> This issue was noticed by inspection [1], in part because I'm looking at
> removing all .runtime_idle() support, as they tend to do one or more of:
> 
> 1) duplicate core runtime PM features (such as autosuspend)
> 2) support strange, buggy, or fragile patterns
> 
> I have only compile-tested.
> 
> Fixes: 8a3c76523e44 ("r8169: add support for phylink")
> Link: https://lore.kernel.org/all/aw4WwwCvh_cbkKpu@google.com/ [1]
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> ---
> Patch 1 is a 'net' candidate (the regression is in v7.4-rc). Patch 2 may
> not be, but it is highly related. I'm not sure how that should be
> handled, so I've kept the whole thing as 'net-next'.
Patch 2/2 is net-next material. Also this late in the cycle I would
refrain from taking net fixes with no H/W testing. I'll wait a little
more for Heiner or rtk to provide explicit testing in the relevant
scenario. If so 1/2 could go on 'net' and 2/2 on net-next after
the PR. Otherwise I'll pick everything in net-next.

/P
