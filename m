Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751563;
	b=Eicqvgi72cBAbxzjolJwlj+zO8AjWnHVZZOzjuxbcBOmTwDMYk9MqaqrxPL6793RYy05
	 w+uRvEjOGFxezJXFxGiGVOQWuGGdl2KkZIEA+AGgp0+R7fhra27hNXOmkuQeiq8v+xYd+
	 7qV6TwzQhb6i3k50vCxbaRhEzXScKUoBuP3fqhHvaz3n17BwUWiS2VPQGW+a8DIMt1RCr
	 z83zlqbhua1EAISu/GsYE7N9oltBqKL5VPkLoCKRmuwkvqfbjHPlaNcj0LhCL0pQ6wdJV
	 5rh+NLSPUxq1Ks/aLm557c5rDyn9zgfjd6h6UNzqUXVCH3Dk6DSqN///KmooVB+kbEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YCPs/sAOuHHuPvKpjRNRpAIdgPv7WTIE5jcqXLi0S7o=;
	b=2JWi7KB4m/YVpp6nUoZk4eibaF1RFazetofyeV5dWj1epdYwgdKUCxIf2fbOT2AJ5RlN
	 ZdpcBEgq2Of2czNO6Q9S/wjgx+tQ8hcx44KkWp6S/mSo3niEQanFEE1BY6QnEpmTDZAbw
	 HADwmOh5dPS4a9xyytz6/g66H5AiH5G0car0JxV8hJxFe5xkr7ZhoYAGujfN4zb4y17zC
	 ML4MSpZgdRuHa6VHVqAXazQlzEZFrdXfIX4KY4dE4EIpQ2sKkoQdlzRtdp4/t3Cy5d4F6
	 smUV3PN22kAHUK229tGtkhupQCvNNYrUo2AMN/AqnlfhRMw2MU2Y0QjJVkU5hk8vatg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgU8rE7u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B6A606A31F;
	Thu, 31 Dec 2026 21:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgU8rE7u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B951F000C4;
	Thu, 31 Dec 2026 21:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798751562;
	bh=YCPs/sAOuHHuPvKpjRNRpAIdgPv7WTIE5jcqXLi0S7o=;
	h=From:To:Cc:Subject:Date;
	b=ZgU8rE7uh8AzO2A6mSPICQn+J2ChIbYkTuDfSw7C6cJQU2RMAVNueAQ63xPufg4jC
	 LJeTwSKlLQTdAFY78zY8lkQtk5G81tEmFDIeUTYJw8yaVtCXcUTtMY6dqP4afgJzHZ
	 qccxrVavbvZ4Nh8qyydqYVc7eDYKpkIqhM8ZVE/cBy1Upvsl5JMnJ/JAe/hTMj1jO4
	 psQH2TYqmle7f6YNJp3zceVyQaUOzNjBfWQ5cogSjaQJVZeV1bZGDWzAjAKiwuGkt7
	 j4XkDLBE/iCPiMIwp425O84JXAcktRSe95VzhtVTqDkgR7x5CuAnutAWlziHwZsMfd
	 zvY5uS5eBgh3w==
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Reichel <sre@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 0/4] power: supply: lenovo_yoga_c630_battery: fix a deadlock and three error paths
Date: Thu, 31 Dec 2026 16:12:36 -0500
Message-ID: <20261231211241.900903-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

The battery driver of the Lenovo Yoga C630 registers its battery supply
again, with ecbat->lock held, when the EC changes the unit of the
capacity. A task that reads the battery at that time takes the same lock,
and both hang. Patch 1 fixes that. Patches 2 to 4 fix the error paths
next to it.

I have no C630. This was reproduced and tested in a VM, where a test
module played the EC. The drivers and the power supply core were not
modified. A test on the laptop would be welcome.

Sasha Levin (4):
  power: supply: lenovo_yoga_c630_battery: fix deadlock on unit change
  power: supply: lenovo_yoga_c630_battery: fix oops when the probe fails
  power: supply: lenovo_yoga_c630_battery: handle a failed
    re-registration
  power: supply: lenovo_yoga_c630_battery: accept an absent battery

 .../power/supply/lenovo_yoga_c630_battery.c   | 45 ++++++++++++-------
 1 file changed, 29 insertions(+), 16 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.53.0

