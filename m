Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229059;
	b=yMTm5UrKMPzF2HPBUwCsMYeFw3qrOfnZPRA2hvFvhxGydPvxx0jc1Vlzi4dOYwlrXgY3
	 iIgoFTPYHbDSYi3O7Exh+i/yOVADVs6cx43h/IGQr7nuPsDCIrmfqWOp/6nlj0/ix/mxB
	 u/zarXRsJz6ta1RSqarANBVHl/36flBmcVX5WXVDE3WgG9ZilAOSiVfElKu8BD01RM11f
	 ieepAEP5HUktlb88/67ODWu3mYObT2Xeq3ZYV1uRLUFe0mnnlHGJhQ9QSl4kl/oT+kdZO
	 1h8UpaAGOtP3GYdO0TjsdGUYAWVVytAZom34jpH9OuEZecw2BLQbolIY42B1NnUl/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rz1EMbG7iEwcz5QT8lhKeUWz8CQm0G/G9i90aHFqmbc=;
	b=YQoiK7+e4CsQV0BY9NgxjIcO8qioQYXKIsAS9DNWztTYh97lrMD7xMi1tkXxICkf9oFe
	 E4NwTzNuVm1kKZF5DqrKiRcBYyQi4XWMymxRi6VK0MiuFXVX92Kqac0rlSqzkHAtmZ9Ye
	 UxMtJ0eFbCUgHck1kViHKVhblV7zFMoA9GOhNweTvwSuRnY8wlkxSwVrcBC1ZiFzi+zpj
	 Wgw3dhxAtcHTlxqGVmfbYLVZKnjq4L1LzmjplGMIDDcDK1wFGr1vvn01MxBWYWvVKafzt
	 nw8IU48g/VJ7EpN3NW50BqknDiBJd0U3DEMiFe1qvnUy0m5HK4QNmZuqwzfLPtu2vDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UKnRo27c;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC7F606A31A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 16:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UKnRo27c
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-35159e0092aso1409397eec.2
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 08:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229058; x=1796833858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz1EMbG7iEwcz5QT8lhKeUWz8CQm0G/G9i90aHFqmbc=;
        b=UKnRo27chZUZO3OiQ22+j/oPEFDy6fGO5RwZb5gsOkEYbWw9X33TJh4SVfwGV5VYKm
         MH0UKnKObQCg76Gu2aouaPyDtFDG6KQm7ucRMJPpJICrH5Narw+gLD094j+JZFH6qPTJ
         J6rl0mpzLAWAvPCVbXOtya35913jwITegBYNIAb+qvE1dxgA/wkvZj8r0wOX5QCLEZIm
         +TQkuAlgZMq6wmTo5R6Z/b1I9XnaHNiSOgPNb7qaxcU+WSD+3LY35mBNsk3nzBnEFgYl
         HCrJTa0wyEDQ0y84QGEbQx812YMzdPsuPSc8enFr2kS+gpAmb91Snadzu/PWg3LQGqja
         mjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229058; x=1796833858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rz1EMbG7iEwcz5QT8lhKeUWz8CQm0G/G9i90aHFqmbc=;
        b=haHb7XzWHjGd/iIkcpI33xovGBhbvHMH2cNFtJu7IwhY/lB0SygkbK5OngxBScKmbf
         iDYzCoMAW3enuHa4jeNGbRmi3gugV9C+5r7TtAJVDe+J5/KbDyWb8RZQOHOs/JCtQWR6
         zzhnIz7GAGVRBsuQnL3bEOPIhAQAQBywdwOH6Qa/3f952q03arXRPob+gUmfsyzxA28l
         cVNUpaPyi/tKE3k7mud8DSn7I0xDnY4ExBkOWDmYUfzmt0rJUMOq0hexdaBjgTsybtkt
         Y2bukeqh+ZQTTvabn5cKm+tD25CovOnmjwIwNiEZrY+q22kSqK2lvnjhXBfBqgbxBzAD
         AdDQ==
X-Forwarded-Encrypted: i=1; AL+hErFGMpIMShQ5BYpfAy1fXmYckcTmKMvkRVfIuEmgwVAjuxtmWK2Dl/TZMV3rzW+IX30HjG+/xpRrgg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/wNbqrRTTnGGReSqOVcN2seewi5SOIr5au0LfZCTmpZL122Cdj
	P6FSdde2H0qmtqRBm4DE7/fijjCwfyTpuuHWQuh+pUagrp2LxhxsU1mF
X-Gm-Gg: AZFdTZeFBaAfaTbfkRtHMxbeyRS0dg7OqmfLTFDwfenG3TwWph1IAjxLT5R6eLertcz
	fW6bb4d9+k1Jd6OOsoqmIyPlWnO2KoPsIdVg/UFSHO4qL/95Z6d0xjHIrJT2+sco/LvBP74CQT3
	iZDKyWAeJVNJxXnzGjWYVHHbXL+eRgvdGyoqjb7HMwkHMhGhot1Q47AiDwvM4V9pi7OjM+wRqNh
	Fg2cq+3RcsLCvenjOQVDac6myZ+H3NRVXs9WdgqIZIb/IOm8IyK1/5kUQXUT/GL70dfeXRLqM33
	F33stxTRdNZJ9Qcvke+8Evoc04g7FBC1Hk6RBiYFsvYCPsM1QErTG/WDKCO0t/+HVrneb8vstNc
	vi2lZp7BYyibZGuQ8mFO+453oZU1XIlyZZxz+KLh/hr+jmJdkcNZ5rm8u7QK7JWdyGzboRwZSkR
	zN+O3791IIp/K8TxtVlLHBWKCDnyW8mSy7SL+Su23FOSKgi74EM6r26LaeoJQOBGMVSWqoArO16
	UIqeDPPNXSmvorSZd8La5CqNefdp4qr+LLgmgWGXdPVqmJOPt0cvUCm1QaVIo8WueE5e9nWy3XW
	/4+bvIkw+R5noCSljYhys7N8k4KywP30BDKurnvikRcK/9qOMCGg15F7q/ARYBvpzkCNt+v7mi1
	Ey9e9zURf1s+9a2V2Z5fb7e0cMzEYZuR8KCQjlMyYWi6X/WBz8XfLSDomzhdkKctWZfdd3H9mLn
	ks4xm1xphspTEFd4EOLuec8BGgBLtHJPls/7ZBTAEoHgI3tSKHNXqjXGYjPU8NufhkQjGYpAPPP
	w==
X-Received: by 2002:a05:701b:21c8:b0:144:fd17:3b21 with SMTP id a92af1059eb24-1b5566e577bmr57441250c88.0.1796229057623;
        Wed, 02 Dec 2026 08:30:57 -0800 (PST)
Received: from cachyos-aura ([2409:40f3:1401:f75f:3f:38d6:378a:6978])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm154641925c88.9.2026.12.02.08.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:30:56 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mario Limonciello <Mario.Limonciello@amd.com>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
Date: Wed,  2 Dec 2026 22:00:47 +0530
Message-ID: <20261202163047.54901-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
References: <20260923022511.24932-1-navonjohnlukose@gmail.com> <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 2, 2026 at 4:32 PM Rafael J. Wysocki <rafael@kernel.org> wrote:
> Which means something like the attached patch (please test).

Thanks. I will test it on the same machine, with the SD reader unbound
and its root port in D3hot, and report back. It will take a few weeks,
as it goes into my next kernel build.

> No, it's not this one.   This commit is from March of 2009, before the
> introduction of runtime PM.

Right, sorry about that.

Navon
