Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184553;
	b=kkkz7CR7JWuhilxQrxkuRAao+xnRg+rKydtacFNOmfNXUHUKxNQjs41CiZl5soorhUt1
	 24qEeYUHQIYyDm+N1nMfOnTnyPkW1xCSmEl7DVlM7qWjTkrVEX+9RMzXyvfBHRbJ+nWBM
	 7d7NM5E6nCHlVpwx4P/p9z6ADzF1t7fPRmfZDfoSIRfkU+yJfadKH3oo/1rgjfSwhL3O/
	 lpHWOyT5qRemjS9DV+ufBHM2ZEgcg89Vw+CdX7isN1rVaQDz/8rrqqGBojMTyY9Svx8ku
	 WQt/ie1B6NtOr5sdiV5jHZI/xC589GhHDDnZ1xx+8T0KPBBY4VQiDL3kcwReweGheRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184553;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
	b=IYRqARD8Yw3bdA/ppqDmkcsv0A7xbKdpCdRtH0MjxfV2mpRhbFHNg6hvJkPQOVjN1TXh
	 AG2t71hIx1xIroN9dxqQvZZA9DFbMyiQJfcwFSiTkohSy3UbrKm2cfJlvwhk0VU6MWBZH
	 THWeD+Fbk6JlU87gd/nXzXmZLJyts/LYqSd7c5eXszGxgjgAABEpsrh7ThKiSFqndv3Vc
	 cXijxFucKj12Fy7/ncmUKwjuyZF3s2lPRXGMlZVvUHRToFDOeJv1Rs5KV5lTg+cu+WOQM
	 W6OkwfqG58eHsWvJRabfm2NrMey6orFhNgETejh7UKmGXY+J24kM76LqFBHof8Q8lyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWMGK80P;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OtU4AQXC;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E114606A327
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 17:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E114606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWMGK80P;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OtU4AQXC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
	b=fWMGK80P6A/43vDAU3tT1VsN4D6ggoY8djAHOGyWXMjGjlQhDu3AfpIAdw12e229foPboy
	RY6TMHm5Fkf9VrroBVw25Yck+lRxpCntufxK9HWK69NpZzt0OMmjymHapMhcrziy/41t2e
	HYUWYvgWnOm3EiKV3V1UlnNqYXhI1WY=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-695-mYHPRHHIMQ6GdUw87FAO3A-1; Sun, 13 Dec 2026 17:55:49 +0000
X-MC-Unique: mYHPRHHIMQ6GdUw87FAO3A-1
X-Mimecast-MFC-AGG-ID: mYHPRHHIMQ6GdUw87FAO3A_1797184548
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so18186685e9.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 09:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797184548; x=1797789348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
        b=OtU4AQXCbVN/x74DwgGKPITIAnEa79ghJo9526oqzYcOUZYL1Y6kTM70wZJBeL4gBB
         n0rSY+Dtev1MT/zRvFv4KpjbVyENTtyutPBOzK61eDWZw6thoivWAjAonc2VRRQS756x
         /CmUIAZVSwvFYAhZQ7hXRl2Av7xC4Fgz1NvTjFzVkBrrBRPYazwIpEs1L5a/WhtAPq1w
         bvSnb7gkkOvalsBxce4m4JeJOgl5FyKsFPuuTvenqiXFm4zp4zYHbnCiGAq+jBdpe+i/
         hU8O02OrceOPW46CzuDyl5mghQu9jqBuFKzMHBCCCRz8+ebGtf0H1w8H3aB2OQXA0oAf
         l9tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184548; x=1797789348;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
        b=1Xg/bRXC+7k9GpOuShT9EXz2qKHFh1vbmlLkYyzOIFj57uVnSlGQ1sVfFll8BXH5T9
         v8ooGoCbCk4Or3kBjj6wros2jOZEB6elqyA4eyCkJY7Mm7h3T9wFV+8pbLCxJWv3w7nd
         ex3SAA1m5QEV7v0EvfDdwrzugK14hyr5F5mr9LiEDqAJMDcPCDYOx9w0gNNko9ubs43L
         wESEcObRIN6hrd++xDA3580GcqtKYbLPJzoEHAE1Htopvlhh2ZErrWc7lNcPmocRDnsd
         wuQGsK419KHsq7R339BnCG/MrIMzRlU4nvjfHduBn+Mm2j+eMIXF7bXvR2dkZvlK7L6g
         RtGw==
X-Forwarded-Encrypted: i=1; AL+hErFa3nOaA13oH37OT++j9HgugjY8kvfeaB4m4ZJFj3Q+N+Vipwxbwm4OGjn7ap8BaaQko8QoKYg6ZQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+SsxZsPonnlTr9aCwadANXYZAVVq14pxtOhk9Hb29QXyY5Op7Q
	DRxFIwygZ2gRNXz8HlCLGAecYM2TsAoAa075EkYnCgBscKUnOLwpGr7sVC44l71kmAf5yCz73tG
	HPeIkVranBTnF6b01qQxELEY7cYTq8MIEKD1cjamu1nd7u7FI658BROYnMzZU
X-Gm-Gg: AZFdTZebU6h7OOQjyogMb9mIVCGMNJG7ui2Gyz2NylLNoklgAfCr9S4E+sHh4MdV4a4
	zqmR1KNHy6nYQRDCf4WRoXwWPutNQrpndvolwYbBJifykzl+lYyY0WKZrnaHMsFeU2rid3jdtNF
	t08js1aV2c817u3k2wDqEKOrrwiDz66jE9n8sph3Y6nffc4Ru/A/MrIo8brMebDYfQ19aCZh1NJ
	2bv6Ey/XafmXa59cvHe11KzLz94GiwnFbdVrSfBj22lckyR+wb9ClEyl9atkGMU3g9J4sJrd8+U
	YLiZouj2E7zpa0y07uDqSDNhs6Rl7OSUlm9+Lpj3/FoH0YpfagT++t0rBQj49GqwZd1w3GDcTay
	ppeCbejtKA1QUZtisOLre0yVQ2dSL0YtWzD0hGUSANOiNVrAB/OyywaEz4DfY6mTjAXhOx/yS6x
	Me5y6HKk6d4gDRdbM8tuv9sJHgaiz7bsmEP4XmbPvVJtdUW+lngsfk+gHNQ1lprDY+if8GgmWMj
	Kj0h44JOdQu6RoArtRw/ywMV0WvA/eLdKYEdJpAEjlHH0qLsjBvLfs=
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr74978455e9.35.1797184548327;
        Sun, 13 Dec 2026 09:55:48 -0800 (PST)
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr74978255e9.35.1797184548035;
        Sun, 13 Dec 2026 09:55:48 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm214723255e9.1.2026.12.13.09.55.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:55:47 -0800 (PST)
Message-ID: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
Date: Sun, 13 Dec 2026 18:55:45 +0100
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
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-3-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> +{
> +	u32 val;
> +
> +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);

Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
glance, as it reads like enabling all 32 interrupt sources rather than
masking them.

Could you clarify the intended behaviour of this register, or perhaps
add a brief comment explaining its polarity? If the hardware behaviour
is not fully confirmed yet, it might also be worth checking alongside
CFG bits 25/26 with SpacemiT.

-- 
Best regards,
Iker Pedrosa
