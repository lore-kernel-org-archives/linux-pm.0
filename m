Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342740;
	b=GtBOxrmYA5VY+Bfz3UiLP84z7CZLWsIzXa3O8h1IxEaHYGDned5hNRgv6lorjZbYW8Nq
	 v2J6hGnLDhmpm37jJNIP7Ohhq0ZjgtyGQGImMblaLigqmp2hvp+b9h+1RyS7dZZAIIeNa
	 ZILSUc+fRRdTNzmg4U0UpIXxCQJKW4IJPnLHs7D+6czuzVfipXd5y/YOs+49giUo+I7Va
	 1g3l8q41CEshKVLWYKHJ5fKkZ/JaFeR6gb0NPViQhS7Jd/nUOV9DTT7WCJ6kQEPHOtQJW
	 oCmgzluKv3fFew1umVHOAUwQiD615HJ8ffQ75GwV+wWu+coTuB59fV5WJa5np3gAqcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=yxGCM2/6Q9ZhR+W1Zck7hs+se4EbqM/Yj7lMrLu4c9M=;
	b=pew5juQlgSVM3zJdik/yMqZT7lchR7OJ7ByRcHS69y5DOY8Ex14Md8DCOb/HXTKyge30
	 8LL45W2eX488gd0xTJzQtFFifhICT/NXkvAMzC3j8eHDilreWK8b0VpCQ8kvMbHNtFuRc
	 LNvMEIkXHA7qTJ9nLd9qinfkZOXymJvlb4WOhxH6kZ+gQ9JY7hMksB/n6wTGTFjCf5d9d
	 +2nv7Zd8AH8HTnLVvP8w4PAhEojCmaH71ATqZ2DEbCPgXjt8rcbMq+C4Rv7lMPUOllFnK
	 sLB71W5qg98kTlwRd3rYapiWQXAeI6cauKBQWAVZC6ojEI7PWFEnjNrQNN91HRCUvCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc6+Xdoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96D6606A31D;
	Tue, 15 Dec 2026 13:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc6+Xdoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5F3C1F00936;
	Tue, 15 Dec 2026 13:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342740;
	bh=yxGCM2/6Q9ZhR+W1Zck7hs+se4EbqM/Yj7lMrLu4c9M=;
	h=From:To:Cc:Subject:Date;
	b=Zc6+XdohB3aTDBNLjIffzh9J5Qy61Rr8dtNVCveCoNvbtAmVdS7GmTohYlrloEjIT
	 8+k+WV0iiWgdfEiUHPzl4hUWx/c7gcAjFXdBeZpGd9yp3Lg86TDmxLfKnSVqynSQsp
	 4ly2hN3qYu0JjkPzyBhDSJS7UzEtYS+Arr7puWBqfsVS6bWdfvvDdLJPEoW8cqblKU
	 YmOmiq4js/YruB1mSgul0oNm4t/h0W+ubFd4ZOsWGAcGuilbjtzcvDrOl0h9tqQFsg
	 cW3q0r9onFe9gCoykcT/a8TKDTG0YKdpjOCFphGBWKvVMldeZe5k36irqSStKDsT7r
	 Tf3nbreDIItSg==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux PM <linux-pm@vger.kernel.org>
Cc: Linux Driver Core Development <driver-core@lists.linux.dev>,
 Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>, Dom Cobley <popcornmix@gmail.com>
Subject:
 [PATCH v2 0/2] PM: sleep: Fix no callbacks check in smart_suspend computation
Date: Tue, 15 Dec 2026 14:47:30 +0100
Message-ID: <4784375.LvFx2qVVIh@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi All,

The first patch in this series is a replacement for

https://lore.kernel.org/linux-pm/13040759.O9o76ZdvQC@rafael.j.wysocki/

that uses a new device PM flag computed upfront instead of trying to
retrieve runtime PM callbacks on the fly on every suspend attempt.

The other patch is just a flag rename to make its name match its
purpose.

Thanks!



