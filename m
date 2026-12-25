Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175702;
	b=kZeXfMeQemj6V80qpJQg44WvcFWJSWqfzM86/jGa4ONZixBdbC/wq3ZzHsGMOgzUNVhb
	 REspgvp7RHOH8XhfnGhHVtjRtCi5B4r2Y3/300gpgmznpd4+xOgIQhlg/1YYcgLbZlo0v
	 wcIIuaq+fI3ENL0s6NhanmZj+N+14QhFOyn2puwT9v77CMvUl0iyZ+5/GhYccBYEPvQ6b
	 LC2DzM6dM/zTd+4UqEUR3jw0OYfDOcPiokC8Yc12ZesRBn0NatnnvSrCiPd0ur0jwyCWo
	 FlbMmCIyy9i65d4O/C5YZGjhEVo8fhY1UE/DfVf6+PZ20rU4XYFOWrqaAPR1ijhVS9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175702;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bWDOn81t6WdP/HAqZHOq5eoxvAwZoGsdajd3kyLvt4o=;
	b=wmeGyFms+rOFxsHBkN9Os1NBuz4jieYXAt1gSkhHpON23ef63/sdGfqpPcSXlt5hzxHI
	 XnT2whysgU6+AwDEw2R44YQXeKbaAz+oj8ubGP5nkAeFbUMS0GSA1GZ5JLWQ9ZZa8w7Y2
	 2ifGhcgbCxX0ILy8I4IUbXqRNzJhwLFdcGOrqXTr/cgu9fgEEu0tCc9+qH/ZSc5W0vHD9
	 RSmxmbqvZez3gS7XBFzv3HcCgDz+OCKw8LEK04zoVcnqxiRLp60INR7UCKv6nX/65dCNi
	 +oNkhkkuULHfP3N+1gLMLQix73DmjSDPj//ZcFvZ+EWOTwymvAHoKgxG0uIPOOQCkbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Oe9RXyJJ;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 340B5606A31A;
	Fri, 25 Dec 2026 05:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Oe9RXyJJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=bWDOn81t6WdP/HAqZHOq5eoxvAwZoGsdajd3kyLvt4o=;
	b=Oe9RXyJJPHcx8zcS4+sJwVsOEtx5hzsX0C3iLgFxfPQhcN3hYhX1hO/hHPaETp
	lMn6BqPuS5GLQX4BGdEvVfg+FAXeOke7ewXjGb3WHm8jkgXXsKyz+PI4ZUykq2jU
	fFaVDID37AKa3ZKqALw81n0JEAkXpXeSXnq2jOATRg2Ek=
Received: from [127.0.1.1] (unknown [114.214.189.190])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDnaD3T+y1rZzOaAQ--.239S2;
	Fri, 25 Dec 2026 13:14:59 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-pm@vger.kernel.org
Cc: Sebastian Reichel <sre@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3] power: supply: qcom_battmgr: do not report power_now on SM8750
Date: Fri, 25 Dec 2026 13:14:59 +0800
Message-ID: <179817569943.2904152.7736250069150290642@mail.ustc.edu.cn>
In-Reply-To: <20261129091917.1324744-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgDnaD3T+y1rZzOaAQ--.239S2
X-Coremail-Antispam: 1UD129KBjvdXoWrZw4xXFWfWFW3Ar17WryDKFg_yoWktrXEkr
	Wqka97Gw4UJr9avr1fCFZruFZ7Gay0yr15JryUWr12yryUAan7WFZYyw1xXrWfGrWayr9F
	k3WfXrWxuas7ZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbx8YjsxI4VW3JwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr0_Gr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxkIecxE
	wVAFwVW8WwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F4
	0E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1l
	IxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxV
	AFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j
	6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jeeH
	DUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARELB2ssWadj6QBIsn

A second and last ping on this one before I drop it -- v3 was posted on
29 November, and the last reply from anyone else was Konrad's on 23 October.

Nothing functional has changed since v3.  I re-checked it against master
(8e6c3adc) on 24 December: the patch still applies there, and qcom_battmgr
still publishes POWER_SUPPLY_PROP_POWER_NOW unconditionally, so SM8750
userspace still sees a power_now that the charger manager cannot interpret.
Since v3, for-next and linux-next gained the taoyao variant in the same
enum, so I refreshed v3 into a v4 rebased on for-next (context and line
numbers only; the added and removed lines are identical, and the commit
message is trimmed to three paragraphs with the same facts).

Fenglin's reply on 19 October was that SM8750 supports the property by
default and OEMs may customise it.  Whether gating the property on the
platform is the accepted shape is still unanswered; my question about the
conservative form on 23 and 28 October got no reply.  I am happy to rework
it if that is the preferred direction -- even a one-line "not this way" is
useful.

(AI-assisted; I reviewed the patch, built it, and ran it on the hardware.)

Thanks,
Qianhui

