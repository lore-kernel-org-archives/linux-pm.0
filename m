Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068483;
	b=IbNB/IbhrcJFkblbM5D+3qQ5B1ZkF6kkzv5QNsMt5uN759AnlnyWkZFO81df0fHnGQzg
	 zkj6BrBRcIJIaDNO12H/SitsogBJsXVWJx6Kmb5IkJ1hEz67VXF24+7xFR7d9DlfhLhBH
	 pcbjYzqOsmjkJ0ZrwXF/A5G1sTGT2grz6rmTOZzfcmE19a99GTDIauRwba6vlDhMg/O/u
	 Qb8pRZ27Dg8/R2R9DuZ0FqFEZuBFdGcnNQEYQagqeWCT7cj2F5BVpSGUNZmCOArgT5/7p
	 pa92SQ+Km5Ih6PJsM7EpcM6w9ltuykKVxVZ0Nw/hH6rPVGX8NtUGIFN8e1Zn/uvi8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068483;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Date:X-OQ-MSGID:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=G7mfcMx6Yk7iWefW1fpYW7iH5kPxPKWsGGPTUfZjRxI=;
	b=W9j/Zq8FvQHtsoa3NtE6Haq916OYTbtv5JeCiqecnclQJiWOrgPyjmFMcDqMPOy7cvWR
	 Zbb1lYkogyMCj8v1oeTvlaWwLkPHSML92gV7x8ZEqB6xFlkcDF2iOQlI/ynLPtJSGrrrv
	 VNaeUKNlN3K/WkhC01cJ5I+0OEI2uY56F3ZsjYl+DDTpTEBhbsred9NDOyBd2X/xyk/6x
	 rUb8ny41MqJG9inW2pPfMwWhghQrHpm8OC6xIkkxZ3U+ECjOp3OZQPoHeMUHIp7WDQTaZ
	 noO47yeUx578amPxlRTfmIIQKVBnO2eWoobJC14xM9HoDbub7ln05N819EacyfYyJzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bvDkyp4h;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A2E606A327;
	Mon, 30 Nov 2026 19:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A2E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bvDkyp4h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796068474; bh=G7mfcMx6Yk7iWefW1fpYW7iH5kPxPKWsGGPTUfZjRxI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bvDkyp4h7KVL9OCJKW/+s7T1lkjQnAa7rLBAvMH9gaEJbNjQeE+0DhevCU6SEUzT+
	 F0YpQ+X5JHA1P07gU+wSI8MmNARJplsgFklrE5bhbhtZoJrJuXfKaNLEGUEwtm5ACr
	 pKVmsYt5PJf5GiSvKnPQip9FHJK4HJHIWPjfl1tA=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id D991AE3E; Tue, 01 Dec 2026 03:54:25 +0800
X-QQ-mid: xmsmtpt1796068470tqjrgyse6
Message-ID: <tencent_BB1D4ECB8026BFC39560F5EB4519909FBA08@qq.com>
X-QQ-XMAILINFO: OQac6g2KrvnWd+qQ2wxvXjpxxhy8DN+WMvG85a38JR1jGgBtou1eOPbpD02edi
	 C/+ffpEROS2IhVh+WQQFWWnoFFqvQHavM/y9KlEcbBA3Wz8GgcegNMdX05OM6PpRA0DWwKzy/7Gq
	 xKyUivwQxB2HHMEqVU27xjIaK3BhdZJu5uqCkfW+e6xK0I9PnatLdOJoQzfBhiPPB5tjneAoqhWB
	 n8UdPRPa3arNzqtaHsw21P1M/0XxsJkSCqYVKt5q3RYo2vrD1sNWH6wS4NAgyW8XPH3R/sEs5tlJ
	 vMoF6gPeUoK30YYz7/AmepFFW2ycj75aEIeo0mWV3WyfHeqjOUVg3/RtMnHZqXK6YQer8zGu3GxR
	 JN2jB7mf0M8yXcA6+O/fFRYKJRvTTyg6CCcbqQ3fpIfi/Fz8qAwQpL+jPf4P4a7uqiRv0E/pVAGT
	 XTWpIfSpm1BC18rZhO78okDWiQTcMsMTo0g1PGyics0JnhwxQsWLKL9lq2Ys2FaF2eZ6i1j4bhUf
	 U+CmHWKp3YFXJ1TcBRIsp37kR1zunCHTk0ugwQYn5c7GGK8r00RLo0SsR2WwJuB29QsZWpxIVckZ
	 NLZ4hQf4jNtQ4CTWAV/bDJ+1hvWI7u4Whph7coAwejGgYLnSPK3LjkKcasWfw/l9KOiFO/ZNgZEd
	 pbcXkJP3SygE3kVEwjcqDGG5dKn5pbovCIlPwqxjV0GWwjzhFBlPiTQcEzaunD9KwbqbIIKvm8AQ
	 zFxCp220gXiAF4r8Z+fTiaIOSQ+KNe+xU4KR3Lq4+XEdxO8Ig1c1UqSkMYd7MxsTMHLy3WaNbU4X
	 Vxozbz7yuUxhs2KKR1+xW+306DgrsaXMaC0vRWw9EaKCU6gPzPy6QCZSN+bS3bPPR0VpirCGRkrn
	 M9VBN/5HJsYgUXIEhOyjNRFlMGyqYwYr9nymvdwpu6BE77R2gQMubOtdrLsGetd6qCQlgLlSnhLx
	 /IB9MNbpn46XJvPOTQhfqjD1Yeh2B7EP6zpwXnwGT6WHp88o1wox+28MszzoNg1CmtJ6aYJQdc1g
	 ujkWHXwoolyCx1Kbpu2ABHADfBbnoqHBnFm6uTP7WW36HLmyCNIfgtgP+HhHg=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
Date: Mon, 30 Nov 2026 19:54:30 +0000
X-OQ-MSGID: <179606847042.2563946.6740135989708913257@qq.com>
From: Jiawen Liu <1298662399@qq.com>
To: "niklas.soderlund" <niklas.soderlund@ragnatech.se>
Cc: Biju Das <biju.das.jz@bp.renesas.com>, "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>, "magnus.damm" <magnus.damm@gmail.com>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal: rcar: handle runtime resume failures during probe
In-Reply-To: <20261130153801.GP3898744@ragnatech.se>
References: <tencent_1232B47EAD6812F24557C6090AF0E457A805@qq.com> <TYYPR01MB660309318BFFA01D4A4BA8F6864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com> <20261130153801.GP3898744@ragnatech.se>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Niklas, Biju and Geert,

I'll use devm_pm_runtime_enable() in v2 and check its return value.
That lets me drop the explicit pm_runtime_disable(), including the one
in rcar_thermal_remove(). The pm_runtime_put() there still balances the
reference acquired by a successful pm_runtime_resume_and_get().

I'll also reword the commit message to describe what probe would do if
resume failed. I don't have a report of that failure on R-Car hardware.

Thanks,
Jiawen

