Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528694;
	b=j4jA5Ujw0ponFps4RfkxXWxq+owYNd9/xQpa0fmZfUCu465voMIIqNW42Z4KADcVtTUJ
	 GbfLtunPshKZPf5aSRaJ1mmvdSXGHTb6seglN51b1bHjQ0/LiTA7JDelj64OkyZwKJCp0
	 scmso2Ie5yLcL18IXpuVlbtZO0KhogQg9i3CM6sPnqobui/tnFb0MobKZcMshQG4f8rPs
	 G8DNx3Ypy4wOsc5b8WpV15bdl79Qs5hvazig4I/vATSj75MjKzdF9WlW3xRrBeTGv0uni
	 91OHO/ZsZrR0WzVAF7NzsYwYc1kIBlYDVYzT7SkCJj+w9dtKV0rnoM97rmNxJ+4rSOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528694;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=hoddgGbgTIlbmE9rV7wDz5n7KIqJNXaFgvbvtjwaciQ=;
	b=SrGWL+a6+FCohOVxl2wskKJcnz8iIVOCYM27l7eJ3Ni45MUqNQle2MZYhkUbia7pUNOz
	 FUfMmqHJWZgwwVdI2Ui1UpS3NzgHkrPSG6WxiIPFPonX161BoQJd6lYrBpfN7wphOTXF5
	 tMjxsb32ccrv57dJbcRysspdWUCU+rL8s5begFvi7JtCrh5/hpCzU9r0BiX3xW8L0qEBL
	 Q4gLfhgw9PxPLUgKGyLHEbPPpObCnGGkp7tsbCLiRr4TQKbgt05h6WS8RrpWHhdrEaYC4
	 OLkCyzEDOrtuKipYtUuMo1sZNMxkCYZun83aoUN59IPT6a8INuAJtGy0Bkh3pA5uk4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA28606A31F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 03:44:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92E21F0093B;
	Sun,  6 Dec 2026 03:44:53 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 5152418205E; Sun, 06 Dec 2026 04:44:52 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: sre@kernel.org, Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: krzk@kernel.org, linux-pm@vger.kernel.org
In-Reply-To: <20261203142904.917453-1-202300460064@mail.sdu.edu.cn>
References: <20261203142904.917453-1-202300460064@mail.sdu.edu.cn>
Subject: Re: [PATCH] power: supply: Fix potential work requeue during
 unregister
Message-Id: <179652869231.342066.4881722074681921716.b4-ty@b4>
Date: Sun, 06 Dec 2026 04:44:52 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Thu, 03 Dec 2026 22:29:04 +0800, Tian Xuechen wrote:
> The deferred registration work calls power_supply_changed(), which queues
> changed_work. Cancelling changed_work first allows the deferred work to
> queue it again before the power supply is released.
> 
> Cancel the deferred registration work before cancelling changed_work.
> 
> 
> [...]

Applied, thanks!

[1/1] power: supply: Fix potential work requeue during unregister
      commit: 7778cfebeb93187a47251df6ad3fbbb5709e6786

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

