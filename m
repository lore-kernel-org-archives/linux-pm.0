Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722929;
	b=j3KwvEg197KfulLo0ByoHHAkfhJQf8d+I/bMTHIu6hPRELBTx+v7IuWVTq83z9aC7CHs
	 aWic8zI+VuNHqMXW9lmniPI7RlQ0bE0dt1qHAXUsAFBApoyUmz4XArzMcxEym2LBKeDzJ
	 5ZhIJvBNxNZrbNB3d6CPVpVOyIZRyxYy7pCQiMpxfYFlwu1u9oFVmALQTdVbSfnmyDjs9
	 7WBJQ7VkUmuQr1RF+MpXrceQEG7G8aVYZVn7xJuORxHLSUz33CJv+5JLm67OYDuah0fK1
	 ntW73IkzncXYuICasxmVOjktJN6nhqfnSXJbhp3t7+Y5AdbPYO8QxDwourn8SVQ6PkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Jm/f96/jx3V8QuEdrPIZaHTdPuP2EPL+hDwjNA6OauM=;
	b=hI8pe0rZrEYpqsRNab53Qec6N9ts3RQime5hQzmjw3fm/aOpGSV+l/0IwwzwbGWhqqzH
	 FWA7YzMrAGl6XAVRzsXsOZEPY2lTLKyiHfKbb4JuvlzkNd+Z8dWrWm4sGuOrLbjFlEzZl
	 TUIVB9cGUP67mbf53gLK/7mxuDlmLwmuu1mYJhRAjrbR8dNrihZSikccltpmcLuQu+vH5
	 pYrZiOlb43LHKIR10iQsBb9v92UleVMuOdRFCRZre+P8px5eUqtAS6doFWN62CrGkKZm1
	 lFUlTkOqyeNUBRCjyzs11Ys+ct8HPdrW9z+QZ0IEaKOZqZGVzI0ScfcoVPja29PeVRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT5AK0bL;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFB9606A31D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 09:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AFB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT5AK0bL
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a20a4fe5so1513095e87.2
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 01:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722927; x=1797327727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jm/f96/jx3V8QuEdrPIZaHTdPuP2EPL+hDwjNA6OauM=;
        b=bT5AK0bLVJH9dorMNFoj4RsFA7VYa9S0TF3SiJWR/aB/7xxbqK3i2ar+G+9EXoKnKc
         fPTWys54qZtqZUVOrRtzvML+UO8vd3y5CBoAbQUXSXOQjEFyGKN8F4EhoZE4cL1A9+Ky
         SBbmEWs2GXS2miO0jCC6TlHhhuXa/FReZtQnRe3lFFvRFlWTryszOP3RADC9w2QM9wmh
         uLOgVzhhG5XH5O+sbFxwsvk0fH1GX6Ibnkw5fRU81pALmRCGzqepLzWKVNTf6orqXlpD
         stSD+hg/0VC1/QvyASu9Ik/S0zCEJzMH2cuIp/yPq25aB+adj1JdpkXmR8y8jw63qq8m
         TDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722927; x=1797327727;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jm/f96/jx3V8QuEdrPIZaHTdPuP2EPL+hDwjNA6OauM=;
        b=dWYy5hMsh16OCfTvaeadiOXgPkuNRD3g68QxUaAagiHBzfWZKjuQsmV+oYH+L8SBCh
         Vv/KpLlsk21YauTquTjouSgJ6lLX1CrBxV/zuILYkR1Mvk0TPPZY++sTRwkvL+BctBEx
         4iMi3NdEzVCe8L+l8Z2GsK3B01T2uI8z8ROJl/6EKIBREQ0vyiqVDP36H3WcNTf71lnt
         mTJIfaCzDrvFSltwhyK55Nky5JJ6pnzw0kF74aUi8HFZgxtla3EvSjY6hrLUbmOcywLM
         2kysvaV2+tUTl/Cmxj1fDJDVUzwTOh6WwQYA7qoCJa/RhKXKCJEkNKfwZn3l7W2dDdE9
         ivUQ==
X-Forwarded-Encrypted: i=1; AL+hErGBMXoVmGOH8Near2XM1mCvtGyZz5o23OcLyuOXSggkW2onwHobtaQtKN3iXjS6FhE8YFoujH9D+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEO5GHKHnaUEWBOSgYiOzZoGySsNduAkrSog0URtXX8zIpAYjSC
	x3KbE5B3iyTM5S7V+cObB4FsccKTVIJgEOWJs0qvpTbqSVzzmo5wH+tU
X-Gm-Gg: AZFdTZeQ9Wd8O6RRGMsOUm7MzWDFJdAVXhHANE7Y0zBQz/kuZp9FE2fnuvlOHGNXOvt
	dU4cpU4rLKlUqSxP3LYiO9RHkxZZ83pEaDtd4f3ZxBYXE0pfsep3T1WKaxU9kgB0k7DmuA6OaG/
	2ml46fhizkbuEBHb/UWGwehTN0nLXJklWMQCpoE6z6J7jq0NG3AweD6W02nYIizsUTb8jsycVrh
	zSBchJDVgmpdmZMrN/+URXTrUSTO1BmiZmYMYPKX1pKLXpt3VcLj9DW58FODPfpHcWoTRFtTnnP
	ZaE+O8v6OQzhLhkSbB9xy7HcJKowM+R2tISaZEfGHfQTZjyo89CHAoFKknV+lLGappdC7jSFJWe
	UJp77FXsavWuGVFj+pVbCU+FwoUqgtfMekGJgWS3EWO5KLQOz4DJs4NjxAepfmFEEWuJhhr+lFm
	KspQKaGea4rXsvcFcVwYBobV6hMytw9FWddBqu0JLd2+988P/zkDSPIUpKv1vi85BxdgbHZ+Wc7
	G6NPsOFFjWmpJ9rhzQLkY8ALe5xGLJfal7/BaiUengj/vIqvaoAsvHYwUTq9FDuH91sACoSIwul
	eWPajS60h0WuNtaBr+8+N3e0Xts7v+qeklWUyjo0yvZkuxYdpBvgWBKtGO3dgV326se79wD2zNG
	5jhOMEu87cQ==
X-Received: by 2002:a05:6512:2314:b0:5c3:a2dc:1712 with SMTP id 2adb3069b0e04-5c3a2dc18d3mr1362254e87.65.1796722927195;
        Tue, 08 Dec 2026 01:42:07 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b022ea8140sm17021361fa.6.2026.12.08.01.42.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:42:05 -0800 (PST)
Message-ID: <466551a5-e7d3-446f-ba07-e4a257aa72af@gmail.com>
Date: Tue, 8 Dec 2026 11:42:04 +0200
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
Subject: Re: [PATCH v2] devm-helpers: Disable work instead of cancelling it on
 detach
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
 Hans de Goede <hansg@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208003708.568232-1-ericyunlinchiang@gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261208003708.568232-1-ericyunlinchiang@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 02:37, Eric Yun Lin Chiang wrote:
> A driver must set up a work with devm_(delayed_)work_autocancel() before
> anything that can queue it, such as an IRQ or a power supply. Doing it
> the other way around is a driver bug: the source can queue the work
> before it is initialised, and since devres releases in reverse order,
> the source is still live after the work has been cancelled on detach
> and can queue it again, to run after the driver's devm memory is freed.
> 
> Such drivers have to be fixed; this change only makes the helpers more
> robust against the bug, it does not make that order correct. Make the
> helpers use disable_work_sync() and disable_delayed_work_sync(), so that
> when a driver gets the order wrong, a late queue is dropped instead of
> running the work on freed memory. The next probe initialises the work
> again, which re-enables it. Say both in the kernel-doc.
> 
> Link: https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>

Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>

Thanks!

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
