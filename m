Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831555;
	b=PJt48XUgiBFsr/AU4BoH2GCh2b+u+TlerpCjGnLeb3c7K9EqJjN6cXtrnQaA985lerLQ
	 dalqHR1/fgzzCOebb9Qm7TQ9MXlbciuHYeKPDVj1OALRrzmNDD5FBfxBKUDC5X5WGfTxG
	 jy4TjEcbiV+7e91sP2rqDiLIrC8IvkhJknErj7FtG3tSh9mYRgw8yDYboRVQMd3NmHhPh
	 GgScKc0nDepjKCa2cknNMqAFlsHoHP9RxrXmkpYRg439NkW2YLDhASWSjBTTz/hV3wEOw
	 IBuVcK1uHrbwsJzhaAG5BwVfhrBEqGb4ztWQW9ecx5qBISHAq8Qlo0oNdQRKKbnF4TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
	b=xGYwRFrvplHYk9y0UpOVybrUeWI7FjEyHuOPXO5h5g/tlEBW4dlicn9rwNaHXMqOh0cU
	 D2jOeSe0SswJivdPgwsaEVdXOKOaVkhu2HASh7OtPNQA2EEasRmtkfbVySe+qpqwgTcSb
	 tVgn8FfyLOP7Cpi0oX/c1OYfiyBc8ilcaqz1wEEtDwDPi5Kto4PHW95kF7kqj5o6X+fA2
	 KEBEleOrWq6vgoYd1OqU5SE75gY33rs/+5V8pjSGRdp445gT793Yn/O5mrzj3wVQcTeEt
	 PDbBDEWs/gZemgRVSQm+7RmvM9V2TGaPvLAL6UCLo5HOhSInjO+85EZzMwlgCJYHh8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWlMcRwm;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C46606A334
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 05:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C46606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWlMcRwm
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-58050214aceso516125b6e.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 21:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797831554; x=1798436354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=JWlMcRwmQCMU2SP7zuzPXsY2ZcVR947RzXqXUONau6nrcuyLOG6BIrlhY+QYjTemRG
         +bZ0g7JHFudh6AwLjwhtv/5duWBzraZ3/S2wVvFaJmGf0r6iWtc00FVucBC/Mp1WM9id
         hx2cPw+Dan/XMSZebpD+m6oXhun0BkM6NL2fv+0Ngq7CgaGuoGTFZJGiwdLs5grA5mnd
         +VRugHKu1hI9WGrLa6/VyySg3XgKwKB02TWCEa+LJ8eJ8vbqJsVYylL53e5GrXPD7Skm
         vfZR21zWYPPZ4O+jmHa13z0ehFS/oU3NXTgINRqAOY439ztqYWUlsUaGACPTI2Hytyyo
         qoxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797831554; x=1798436354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=aPzdTv9QEdkOOj7E7A5c4TLdqL3FpNLzRWiuyZYrCzS6jBXG2owgnp2wCFWD238tJn
         O4KoSsFS8627K6Si2nyZHVXbp7G6ODbwL8o1Tuexvf/N4MGeQiRIredXHagi+/IMWl7n
         b0hfeCRYFRhcFN0fm/5VemGB+c7QBn1iCuTTlosW0g1GUp7V/IQ7VrmX4VyXUreIVRtC
         Eh1BR25lX9/0BzCtZQOi8Ol7TXypUbDqmC+o+3YFjdIYba48mKG15MGETH3cu9fW5/8v
         TtPHK9ag/sCClP6HLYwyArfUAXP6i4tsIkiU36DUHRFmLkLSucv1e9jN6QTEie44MRcr
         u0Ow==
X-Forwarded-Encrypted: i=1; AL+hErGOhf/9Qx8k7CHZQQAh6lpn3s4A00pMPCRQ912bGgzU6Djay5/Q5PrcZ+O2v3LVH68KtOU0u8u48g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+sQEVlgMl3gcA8RKpDYcosKXa+eYEM5Q+F7b9soRh+e5bTosw
	SdT5isrB3qkE1Tla3dSh0GAizYoWY38jcZwJySj7oveGlZ5hRAOiIMec
X-Gm-Gg: AZFdTZd66aj8vwK/3tN9S2OmjZeW9Fs2Cas+VnduvFUbOT6gzLmzgkdl6uN/wk7pmUj
	QMiuOMSesCr2UwFW8BgCCeYMf5ssVWvut06jTwgq34DMxONgK9Pl3kVCA04bMQPwIcllswRCXAz
	dX5B0h2n1FbZdqUsHk0aqFfAq247RT3A7gc0EfJcQHTypSg27tD5apUPRaN4fgKhL5ecz8xV1hC
	+pV5pjs3jSK8PToVbM01QQS6CUWNhTd/WzyKEr1e1XmcW7nMr4FNzl5aUE3XMitOQxP1t+58ieT
	H3xHg4UCbuOXpbw7sMfwbOJ3hZmqLfA89Bg7XPeTdboa1NZlJKtfb8jZGB36A4e6UOqrddEMTr/
	7aW+BxQNVJbFlO935WUbmYcEs5cN+584L5HS8oP3kQgJZOl+g1m83TfrshvyqteF5CRVTBKZUn+
	C9Kh16H26JGGOq9QUs+8lzHGovec0bs3veO8iaHMhOYHRQX6zjZCpxnJDRXc4dM8VGONoARPAq3
	tZWVqagtm5+jEofqhzj+RMDOTz6zS8UBKymsiLZzuLW1Rfm2cKzTXAvKrrzNBcAsujBTEQpchPy
	0mTnuVhtKAVWXImqpxIT8BOSkaG3gHR+hMqAfhX5T3GFleHg3ZwO/FFHIeYIiVHKZ/QMBwGu+pE
	FOlE=
X-Received: by 2002:a05:6820:81ce:b0:715:21d1:b87 with SMTP id 006d021491bc7-72eb458058dmr3480930eaf.0.1797831554445;
        Sun, 20 Dec 2026 21:39:14 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm2263833eaf.8.2026.12.20.21.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:39:13 -0800 (PST)
Message-ID: <6e4fede9-c1a3-4159-83e7-9af130457e29@gmail.com>
Date: Sun, 20 Dec 2026 23:39:10 -0600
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
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
 <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krishna,

On 12/20/26 9:29 PM, Krishna Chaitanya Chundru wrote:
> what is stopping us to clear root status with the help of quirk


Nothing -- that's what the quirk does. It clears Root Status from a 
DECLARE_PCI_FIXUP_RESUME for [1022:14ed]. pme_poll only came up because 
it was asked whether pme_poll would already clear it, and it doesn't. 
Since this only happens on this Root Port, I can send v3 as the quirk. 
Thanks for bearing with me :)

Best Regards,
Ryan Brue

