Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351041;
	b=lYgP3NEco+KV4zrz2K47rwddRldGmWMeRe6MPauqqeDFu0NNCdYeJxHEpOWX/w5SrBZJ
	 qyy4kHvPRx3tV647/H2igoCbynSeizITg2WoqfDQfCRGk68ZWPmz7FiqlIhbEfqygrhYP
	 +E/D1ec4hQfCEKsIS4k1XdM2dQ2Zw7/x7utw5tzgvK608oHZWYLz086BvLXVr1DE46P3B
	 /eB/5804ib6msx+QtuiclbphvBbuU358J6QP7+b+nDd/DjpScSF9BoycRuWSPMwMJtv6K
	 FBEI7Qk2y9MftZH3jjteblOTDmyK6dog3wV84JlE44H9ePII8dG+gcm5SN1V6NAe94A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
	b=Eqc9TfowkcCQBxriPpZV/SgYPJfoLxySroUBsiKb6asQESVkQiYHP4WEoWSiisu8lXww
	 k4HVVwPS1cUorsCVd6Vr01H67fojy69A7jYRxqpalanwcy+R2x9gqVSvy53TeRzdezB5M
	 nLxIO5eVX5tmeE+4rWNP2ZSPI2vgHEHo7daYtONaq4Rub1Ldiz3zgKB3IvFjkyUpO+Cz5
	 9nHHpO7S3x8YLIUZPfh2OQlhmE8kPiyaRoaT/cU+l2QavRoyadXeBOnPtV5mU2fUyhm/k
	 4V1bcjBGS2dkkwPR3NTRzR+cm1Q1bYS4OyNZ+CnpbLCYH22F/y4EotYWWARbvtMn7/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCjmDYKQ;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBB8606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 16:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCjmDYKQ
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so2105427c88.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351040; x=1797955840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
        b=DCjmDYKQmKSm/4VFY1fu0VOnAF8vEIWVNS7eER1v148dH0R1ueKgo4+G49ZT0OehHw
         i55mQIr4gmX+l50vKuhKxJyxOKPJOAUn4Q32v7zWDvzJ5xxr9BzCKSwH6GdDyFIZxQLb
         Fn8GUQWfqaXW7ESFhLw4oyDmf615BxSXSyToaKqAaq3YqF+tJXJq6E4iojCADmx5Zkp4
         5z3lUw+k/IXoch/8TKyzla1L3CMx8bk6b29EQ9RDRKZq2Hiq6JhayKYoMTix9Vhva5vW
         Ee5tychuTDSyVtGPjWVQ/I5I0C8Zar5xDuSPPG8Jm2wCQnZ0770FLGVbF0WMQNpXpMGt
         DBMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351040; x=1797955840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
        b=EWTyS5tmOiJhL7cFVywQNygYK4ndptKrK87OxCsrgIhdG4SMhM0OvZ+8+X9QE8jEFE
         dJlbCzaWDGLmlMrZjZ5idjxcBWRdXIrLsaBCXolSL/U70/lXChMfqLBc6dTx3Q/KjKS8
         8dvE20XVCpTQcgLz7Szsp1yxzqRicyw6waQbQH5RMPy35xYcZq6jIDoWU4avkLCgV4WK
         LyuiRpC2IkAUST/VDEw2jqBm0AxLFQ0DyusJWHWAgigc5gLc+NnH1dvch6ea90WkRSPR
         RTk9ZUqPBa5em2jXotJBgyB/kQenFGc0JlE8cAfQcneXt02bqiZtAt0LhAShuIme62ZN
         ZnYw==
X-Forwarded-Encrypted: i=1; AL+hErET0UcDRYOqLeil3vB3b91t8l+ghWtzD6f/yGVCMwxP06RTvTdwfBrKmBNMI6O16zTOQ7lFg7YR7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFFBxBNIutkLcZGBK6M0n4yt0PSZTDB3s4RLPC/TgkqkRs5/5X
	2tAv5spvanaKWBGubGFClb/kNxZkMrk25SHjgAKnJYiK+l3uWOM2aBfS
X-Gm-Gg: AZFdTZdaM/lJFmGdqZa+lX54qNyFzUQspT31RlKTYqynL6yKw74B3GcEDPpM59J0pRU
	HXuzpbL1bViugU/ZpP1cA/VkIAL8kzCoXKG8as6Uy+asA5OYVmsPGeYiM5x4Rr8rja33Wut4eD7
	kW+FHcD6QEYmSh+OjhJA8IOFsxH3q25end1CU+cKaDO4Q38i32Ljtaoehp1vXRJZhRM2Lmf7mE6
	9V85Fyqeup6uQ0BmdCltDm6FfTTY4XypAuQIEl9K+muKfnCIj8YEKTd+4FqSE8+wndR3Lpvwuwz
	Mlky6L4264/i6UjxE+cNw65lBXy5C6tJ8t8FhtulDzm8b7+Z80hN0GVdbDku2eQf4d3e2ubLETJ
	t1Nbr0BmlgJmeTWBW3a6ECYjOq5S98wENPw6BMP6fK2vjFvu8zkJgbpjrXr0P15KwYuX569qinp
	VnIcfnkwSDaQ9U/Fvvrwjr6VDMZQKYqWPfthYecHkVsH03BovuRtEi+/EfHGG6wBVXY8G+2A8c4
	APiggVbVLXh82aOirvOu6rayt4M1LOWPNrbPzSZd1X8RXxT/ryLI2M2KQUQIboP+iU93ZplbWRn
	SchJ+fm2Sdg4AsWPyT42Zf9AW2WUVVBw/1xhalj9+4j9q+SfIw8k9GMuOSm+GZk6L2dO0pTaCjg
	=
X-Received: by 2002:a05:7301:9c95:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-389fc90a02amr12085202eec.8.1797351038264;
        Tue, 15 Dec 2026 08:10:38 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:37 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/8] mfd: bq257xx: Add SC8886/SC8886S register and type definitions
Date: Tue, 15 Dec 2026 16:10:15 +0000
Message-ID: <20261215161023.2055073-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-4-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-4-jerrysteve1101@gmail.com>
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

Hi Jun,

On the SC8886 here the manufacturer ID also reads 0x01 (0x2e = 0x6601),
so the comment holds. The SC8886S values were not exercised. Test
details on 6/8 (RK3588 laptop, 7.4-rc6).

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
