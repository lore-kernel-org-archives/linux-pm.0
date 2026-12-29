Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581129;
	b=amq1iYG4Gp9Atouk6mCGycR5HsP1q8oFCHk0yL7swHiKVxD9Ss2Hj80yc2eznCfqr6vH
	 Azs2oyfWnJqx3KQNdrel1JwHdGhYByvnZzP9LGpEnwK6MiZFMdChISU+4ot6wpVPidsLq
	 4+uVl0V+at4PvRWBsQP9Db+JyBCWa19bysd+u8wslc6ERSkE6Mw5u3eHtZbNrQJtyarhA
	 O0vtJcvOuFA9T49CMzA4E9bD9t+QD3xlT2iZYqQF+f9Qb1iES/MGi8MjhPBuOlc7NKRv9
	 OggEjB1xvmFwMu9bpgZ71yfcNMtgxtkARuiQND5m3kZ8+lzF2eozi0GofhePvNsThZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QhACowB+4q2BHMrI8nNIJIgBj/CLkjvClOxMHoGntYo=;
	b=FsMsmgiyOoAO/CE+x5LEZ2JXfsx2n6VgbaTRphblPbynTROph5zcDpLzrqIIfRx9QMtN
	 EpRgpOD2VBIRrD5Cpj8G2aRdSSOxCCg+W9pzmXxvGailEpCsI8aRHSUwEO2PqqYhDRo/I
	 6yFUVXn92s7h28ddbd7+cS9Bn4zxbowa7fNwisQ8NeG5gpw8U1b52CWZw6sC9VPSFagUa
	 IZKisbSXK9SxSCDUrBsu+IXTEFaSKaObm5PQxyIci2juBwG2dwOWFzGHE0unZnVQLh6pJ
	 Txxuqb4Q4+o3n5zV79VNEg8EaZArF0pZar9sS/fIogkkVaXQ4Lsx83+7Bt3eDSNKXAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRLaDnoh;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A891606A335
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 21:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A891606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRLaDnoh
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-682574db753so2789694d50.0
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 13:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581127; x=1799185927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QhACowB+4q2BHMrI8nNIJIgBj/CLkjvClOxMHoGntYo=;
        b=JRLaDnoh0eewP0XERxIetlzo+4SQUMpFapM2dF1NfY/03GeYcG1MXWfQLxsaN8F36H
         OttOUfh+Oglbi0aXRsHwoMHN67GYA7uZxE6x+tt0QM9hQV4a/Jv0LG7pDawBC6kQ6mZG
         l8TC4iVCikSDnCIVO/C9LVbXbXuW3ReBFadfHSxonwaL6bOaGdQzscQpUqHabkssGLwI
         Usa/nVwyiMG/dtxJhyqt4VUeew18bmlMiBmRQ/wrKiEB0DFCDlxXAM5vtG0cesdrYlWW
         Zo8hLrJpl5c84/WCcBwJRwafBok2SfAGLMZaBEaghQs5uWC2xKBN36wi9e4/kv4UqQOL
         SdJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581127; x=1799185927;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhACowB+4q2BHMrI8nNIJIgBj/CLkjvClOxMHoGntYo=;
        b=hLkszeBvvPfP625ph5Vrg4I/NA0gDGGZ2cB19Cet9OIp4rK2q/iGXvkaDXvWGY7HA2
         h2HDYZdVnUgKa4roNy9HuQPxYftuWQ8rilVoU5EYwwCzafpJj1GFvUIzVR2CKDrROjfj
         qi4y+LXgslS6eN6JvalOEOb1qRUzKFwmfdlDkMUB9XHFNhP43xNFPPmGSx4+h4G2LfDh
         JX3FR1jflHt+F0TSAm04hH1yNd7UeqyA42cq+HSUUOI3kUEF2VxLTzV11fR7iB2tObiu
         jnqHPc4MXDMb4Jw2gpufC3g8b4RRgxN+XMoPFMEsm0MFY9mMRPE4e83BEmg4c7OMS6ah
         mrDQ==
X-Forwarded-Encrypted: i=1; AL+hErGPMepFfusRRVvNU8oYE498H1VUTfzX58mePhcvW48QFOjwTyg8YVGrX9W23MThdw4iIQv5LbglOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4hwRkEDPio3QsdV6oWlUwsctpybxUu5OLRzn9fDO6Lj+mjOFv
	ILxcQF0+WK1/V+v2Yt3GVs3e7phtpHYwEO48K56TRFCdvkrGBSBCi6tY
X-Gm-Gg: AZFdTZdR0qmpADgCsbl3P9Er1LXfzX8LBqVCrxnZ3kh9L+W+L3S5ShWLw/LGyd1O8OF
	tetn5C5kv5+0bFeEfvCXzenwSdGpHcGsWt13cAgXZdHrNkmCGxySo6JBbc+HiuODwse2tfEUj89
	68pmlE+W/FAqRPhaFRmQWj3b+e147uRQAOr5pDV4Ktqaly9eyNKUCHrAlVbHPwz7eznKxU/jmn3
	A50gksKh35J+Ir7HtWvcVmN8zOYLtjjHGhAn9RJDJxxi0VkVeM9mfP9TT0J15IhHlXYqI2D/HM9
	6JZPFegh8Qc4b8RnSrPbeGOw7wJXLXO8wHQFqANQX7cHdzpM5jTywyiOQtvFSma/zYqWCa93DWH
	uPMVI4q4SF2JsBPWRVhm3LYQFQIuMdR3MVMg2NRNMBnytQhj3nQ7nk/PCtzjMDwlGpKQIVRGN54
	hmxL8koRQSVFzM/ixgryI0rGzvJwxxOXzc5cfjLk6eBPMVPj7TAjfMA/tw1ibS5DEQfiSznpggq
	BEEkS8EMXlqwMTwDMJ3F+BrcG6pctosEQvIY7DBAqBSA9kb/k8V0YGz4EkGpTIxGQbaKxJ3lm7m
	EzBaITww10N6AM+tO5pvgaWcw4rDubc+N+V4aFc38tLPcLsy5HHjIShpZMlADMJYAXgXuYhw9eA
	PPPExLF5j4waPI00NZijS70Pi11OL+rEpmBzDCKzI4NoCGoRYcRstdkW6+LlrpKs0
X-Received: by 2002:a05:690e:1919:b0:682:62bd:78ac with SMTP id 956f58d0204a3-68262bd79damr2173215d50.46.1798581127374;
        Tue, 29 Dec 2026 13:52:07 -0800 (PST)
Received: from ?IPV6:2600:1700:4301:34c0:4519:ea06:8959:a8eb? ([2600:1700:4301:34c0:4519:ea06:8959:a8eb])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bd9b0sm14197353d50.9.2026.12.29.13.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 13:52:06 -0800 (PST)
Message-ID: <a1340efd-5643-4f88-bf59-c2c29cc6417b@gmail.com>
Date: Tue, 29 Dec 2026 16:52:09 -0500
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
To: ericchancf@google.com
Cc: rafael@kernel.org, pavel@kernel.org, len.brown@intel.com,
 gregkh@linuxfoundation.org, treapking@chromium.org,
 jaemyung.lee@samsung.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, jimmie.lin@gmail.com
References: <20261211152825.652122-1-ericchancf@google.com>
Subject: Re: [PATCH] PM: sleep: core: Skip inactive links when clearing
 direct_complete
Content-Language: en-US
From: Matt Cabrices <mattcabrices@gmail.com>
In-Reply-To: <20261211152825.652122-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Eric,

I hit the same bug on a Lenovo/Motorola tablet (MediaTek MT6835, arm64)
running a 7.4-based kernel with out-of-tree support for this board.

The two affected devices are camera sensors on I2C with no driver bound.
Their fw_devlink links to the camera receiver are dormant and
SYNC_STATE_ONLY.

Without a fix, power.disable_depth of both sensors went up by one on
every suspend, from 1 to 6 after five cycles. A sensor driver loaded
after that could not power the sensor on.

With your patch, disable_depth was 1 after each of five full
suspend-to-idle cycles (rtcwake -m mem, s2idle, pm_test=none). Both
sensor drivers then loaded and both cameras captured correctly, and
there were no "Unbalanced pm_runtime_enable!" warnings.

Tested-by: Matt Cabrices <mattcabrices@gmail.com>

Thanks,
Matt
