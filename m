Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028059;
	b=A1FKo8bcIb/PK84lnU+2nEP+9e05q+Nm7mbsK5dTHH8ZizC588Sa+Tm0ns+NlNJTTHz6
	 +2+0jjVkpJabI6eUVFK2/zx3PTKs7mESaMHlECiJ6B9MlfK/GbXXilH1vXHzl/VQ5AI3N
	 tjjaEynyT/d/+tcG4HNZTNzVJOzg1q+Y8rODZ5bKPCltbvAXaniu781oLGFstHLs/3da5
	 8M0uSM77AT4NXFAjlJrp8v58ef2pv9KDYkGtC+nonPNKQ48xE795NehLQPFxszi4YsbM6
	 v1rdSCGEhoi0ayJRm8eXz14QxHzd4ahfWPrv0ql93Ptp5LqSiMQ3LAwN5uo+PehrrkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028059;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PpFPyguzGX7KJ0VmEsVnF41G0UvlYed/BZQ5A3QWsA0=;
	b=wizPCxULMWBJfXwatiuPMQHajPNM5MBH7XHbftzUHGVhIe0RSCyiiJFQHOpP+kub9v11
	 VsQwetht+OrnMeoADEBmGeJ1jNlTUfr8vmfOgNJQ4L1QWPx6psv6VitWBkR3r97YUy7kY
	 iJnKwhC8DZp+YrnRNCX4BDMXAHFZQU5n16Na82cKSMBEHd+UqE/p0iMsu20xHRKe2R28Z
	 MI8cDS+GfTOUOZrWT7A/94VxbCvNxbM7dYu8100Zvef0Ioy1ocqr1pK5ieTAX+f+16Mam
	 dSjcRG8CEanMc3YPmN+6CUr1ssOVDVxdQ2MwVQ/akWsCTMiIHMCifPu+3phOxZjvpRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=g4sSHI1K;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80922606A685;
	Mon, 30 Nov 2026 08:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80922606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=g4sSHI1K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=PpFPyguzGX7KJ0VmEsVnF41G0UvlYed/BZQ5A3QWsA0=;
	b=g4sSHI1KoVv0DIATCxzeMMy34H8kF2w1/A4ULndHWJ+bPGC4cZxK812AHtHoIR
	X7s8KwDVfbeb8SPuqc/ALoa3Zql783oyoVi6vPK2cheRMfQsW0oLa/QZTK5FkRJY
	m/L3KsbS4HaazAqjR97rv3R97IJXnvHLfsQtqusiZe7Yg=
From: Bilal Hashim <AeeSec@126.com>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] cpufreq: rcpufreq_dt: avoid dangling policy->freq_table
 on init error
In-Reply-To: <e3b35f70-bfee-4308-8794-6f23a1a2f460@oss.qualcomm.com>
References: <e3b35f70-bfee-4308-8794-6f23a1a2f460@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:39:34 +0800
Message-ID: <179602797471.14920.3454902195203749810@126.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:_____wD3V45GNg1rL9gvEQ--.60537S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUj18BUUUUU
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBnwq9WGsNNkos8QAA33

Hi Zhongqiu,

Thank you for reviewing and pointing this out! Indeed, cpufreq_online()
frees the policy on ->init() failure rather than reusing it, so there is
no real dangling pointer bug here.

I will drop this patch. Thanks again for your time!

Best regards,
Bilal

