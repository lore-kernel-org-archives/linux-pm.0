Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584592;
	b=ylxUstUXNERS/q9nYD5pINzVtaNS8zWpdxjyn0H8v+wrqHE1hzIV+9Q51xbRU11Mtvzu
	 +XxSkq2vNRyKRWxDHchFlGMFUxgm6eAxwn5NNdonZDqqDPNVeHnGRj8fN8m4mH5eiB/C9
	 mgATsouDOvV0I6JBkD5PVyFe9J3y3I/kvP0u992PVVwVXg3cOtUpsPtaq8sZsN6vO7zrj
	 QYgn040YryHRX+mgr5m23lp2s6LLdDQLSP74o3THq9IpVDly9hQD5C66sCTpi7J4DAuPQ
	 1Xf2K/cWIDONHu7fz9FIsoDBF1YOnK6BNEM1Gws6xi6B0oTqzZ4zGSd/JWJ+Gmo6UGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584592;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
	b=MUU22DvLNkgY1BZ+Hy6PO3bQ0zaFNk4hsnBx7vBe2zj5UQni34PRLpX7QMeHQZA7hF2p
	 bUOURi9HhK88n4JRPzmjPa4AzDOTUbP6eg/4LxCeF0BhHIWGg5HKyk4z3DGk0yOAvcg73
	 /AiyH6XI8V41fOtUfgNxTEpmCqj7SvrMaNM/kCX7JdptUweF1kRUQPNsLLrXn1PF0lfj6
	 jo9bnOU/f9kMmjXYVWHM9tRCJ5O3d2v3cjTPyylr+Mi9zh5g/py2Z38yrZwcn+gpY9j1Q
	 hlg9g/C94V13AlDUrCrBzpHNueP6MBDdbgNgl0uUNpGUhgnDU21S+ewMW6lgI2hruyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EC8YYBE0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lhs7nJzV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2D5606A33B
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 09:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A2D5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EC8YYBE0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lhs7nJzV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797584591;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
	b=EC8YYBE0Euq1iabbhB1OQbx3eW2PYdKFrrs8tFFE/A7OrVLcsoxogRYOmahy7BcOjy4n97
	pvOf73wZmYt7XeBvwo2TzWAtQiUYfuLJJkkUqmxyeAGsyknR+6p1PnZnf6SwjjPhUk4B1h
	CGf7CiYa+A6zGUy0s3R1pxfu/FWj+qU=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-274-g0bZWWhRNMmEFaPcZ420Iw-1; Fri, 18 Dec 2026 09:03:08 +0000
X-MC-Unique: g0bZWWhRNMmEFaPcZ420Iw-1
X-Mimecast-MFC-AGG-ID: g0bZWWhRNMmEFaPcZ420Iw_1797584588
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e4e1376c6fso1166003f8f.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797584587; x=1798189387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
        b=lhs7nJzVDzX6ZYfXHJgZ0FrK/ZKa0IwOsXK+3Xngn7TTsI9/QM6OdAki3crj9efcPw
         AQ2y+iYm1erBXUBm7VT2/RjkL8LkradxtRkksueigFcep+GUdCE2BDrPckvAjqK4QGLS
         ITDC1s8PJQdLf+5u8qkkxwUZI2qA8aOFW5sRRORxKPIT5WpkgRIxHCttbkhusw7/tbHw
         sCqfrULKdRoMqCih04D/YP+IhhN8hS3puuKmaQ8uSvToHI2wzBYDNPIsCjRebdZcnXeU
         dfoN58/ag0k1YCIMBgsXVAAjlZZlokdc1sqtsMNMrVnYOAxinwljc0Kysp5XrIE/zr+4
         ySuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584587; x=1798189387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
        b=Yndu/OjVH/NiGl5lK6vJ8QT6s3DxLJZYmtqOsmaCQyctvo8WGW6udxqo7kEULY/WyT
         4wbqkzl9WzIsoxKgnkDKHnFOzbRI2y4axi1Qhrc6nudSdDGfzR8SbM3moln2bjVTbnG8
         yBrQCx+KiIvS/USJAoYsz8W3a0X7BVWMBkNSTbfNI1wOekdo8QPnflWNmmfgIc5EvIzf
         msF5GvASPE/H1KhPGhZgwS+lruqajGjt5t3Ou73PRNKUMnacMHy0M0fLAdUP75wklv8f
         zeseJhQU0qthQZwR7k2NPW08NWYo2ZzWvLYGQCsTTArFWBj5mqvE9DZiiJQxp9TSp5wz
         fQdQ==
X-Forwarded-Encrypted: i=1; AL+hErGV6u/r6Y3+gGEiwyeSkF8hOdbwBAYfRF/EqdZsb28UoLzyTkUgRKIrDO1Fss0RejPQBKpH/tqWsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVKdHnzwnPfRQAvC9qrXbmK80h0CcQnChiQEOB0Fg//12P4mkB
	XAqZnxL1UFT21YcTkg98tcRjxYPi57GH2NSw0pomSkiLQG7qq2HUpzuOg2AG48lVCFFwUtdANkQ
	SwzLZo+XUoa5pyw84hbk1jZbA97WwZnpdZjZUgeNECUCyesq6SZPFIlB/6/zC
X-Gm-Gg: AZFdTZciemKn9kwl5uNKvSn4mZZxEbHGPRuRN3PR4XmjIzIcnx7LBeAh2+bdJyHsk74
	Nqsrto7LygUj/yCpAQG17k2ueUWzSxSCZb5M/JifYY8u2BxlXEINf1W37rxHlMq+FhmXjzI6LP3
	Ur9L7ZJi2Ma6hs4sKuKSvVBmQjhda6hWZ0DBUvgK5S9ghecVx/kNqlnRvitb7Sj49EEpk4nb38g
	ZJmKPS5QDHIv93POt/gwkBlhJXfJMvU46oaVaCBiVNQTG5YDj/83itjmgSCfHiJk9PHjHCBOJSm
	U/5wjOTTJh/3UlmM8TFRb4OGmCsTXn6IAPnopqVR2WVbm7tHdaEGlZynyKq2TAvRc8Pi79UoXOt
	E4IIh2nsfzGcqbcefzcyjtl0S7YCqtb61psYqttpnok65k1a0SSkpK2T4cz+juJsp4uWO1TFNIA
	U1GNgBUjeeeVCCeJyOFsBqxnRgu3GFw0oTAOCLfhT1Dt83jLFjUMCdm0adlw0YGoFS22Dr+wkfg
	tVaxuwhGFC3iQLz9MQw/zuv0OmaOzp7+3PNlwAgTiNprfCZqeJCaogbOO5xlJQZSQ==
X-Received: by 2002:a05:6000:2508:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4ed7201c65fmr2016796f8f.55.1797584587028;
        Fri, 18 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:a05:6000:2508:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4ed7201c65fmr2016735f8f.55.1797584586570;
        Fri, 18 Dec 2026 01:03:06 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm19571686f8f.19.2026.12.18.01.03.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:03:06 -0800 (PST)
Message-ID: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
Date: Fri, 18 Dec 2026 10:03:03 +0100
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
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
To: Jiayu Du <duge1256@gmail.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com,
 lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dlan@kernel.org, troy.mitchell@linux.spacemit.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 p.zabel@pengutronix.de, me@ziyao.cc, linux.amoon@gmail.com,
 shuwei.wu@mailbox.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 16/12/26 17:59, Jiayu Du wrote:
> SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> calibration. With bit 26 clear, TSEN reports temperature. Setting
> bit 26 selects an internal voltage for debugging.
> 
> On my COM260, bit 25 was already set and bit 26 was clear at probe.
> For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> TSEN. There's no need to toggle them afterwards.
> 
> Would you mind repeating the load test when I post v1?

Happy to repeat the load test on the Pico-ITX once v1 is posted.

One question for v1 or for the SpacemiT thread: does auto-zero need a
settling time after being enabled before the first DATA read is valid?
Is the 1-2 ms channel-settle window enough to cover a full
calibration cycle?

-- 
Best regards,
Iker Pedrosa
