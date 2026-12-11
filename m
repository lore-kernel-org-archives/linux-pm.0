Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992720;
	b=2ZNXHzmi6XKmjboEo92X27qMOf+ztz0L3UntQ4Xxie3n8xjIX+RbkXuv8ynNsO/x5uoe
	 k0dojZb2Mr1qujI1zHr6YDVl9S26YnItmj8Wz/0ycuqwCw9sryhG7ehh112dUsuDDUCAp
	 Bka9CFCTjwrKJG7xvDLieLMJZ40rGhEdzDKSFP7pA6rbY2hCajOk4n7qkSierWXH8BkYn
	 eSVu15NJ5VHRFSprrdUxtn7AvictZIpK1F7i5i2F0W69ouGmxPmRVxGF+ciXosUqtNSIL
	 jCuRmjDNy7DwMCxc7gb41V0NHLZ9yglwnMKrivbFNMnl73B6x+Hx5dUfVEYG1CBL/4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992720;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=v3XaApnla8Uk/9X44SxHP5HYhOxwZIvuPvaOMqIPWzI=;
	b=xk7lp6w5/5LEBwZovY4e4RfQ1iFU5A8mFm2Xd/bSyu+VJb7QEKPayaXn6qDi+R2KFyrN
	 +FOTujXPbvXvBqNR+9Gf07oDcksxNtDutis2mw387QWMCORAatR4l85V56YwnOfOAFGqK
	 dpJhboqYHLPndMOedfKgCVBYJ9f+gCgDXozf6wbydM5EbV5So6SimEd6sXuKFUerTovRq
	 n6CgitMTAPzUuESXi++N0gftR41QajMCoXSd8DfLgEhKzMZL8spDWoNKLCVFe4eok5hOv
	 0uO5Ws1AIyCySWlZD+p5O9y7PBhqAeqY4tOX74qlsxkpLBZxMUCIXRnH/MPCxJlSzuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=QBOdanG5;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEA8606A32F;
	Fri, 11 Dec 2026 12:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEA8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=QBOdanG5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
	Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=v3XaApnla8Uk/9X44SxHP5HYhOxwZIvuPvaOMqIPWzI=; b=QBOdanG5MymZUAI9FxSwTOPde+
	b+H44z1RxS3SPxznEhgk88gB9oOSYXX/j6YpWj8qApg4seDvAp7dptX2IcJX2zM1g95bjcNIsdtSi
	t25fqPrQL8va3WARxsq77D9dLvbgOzZSsgT5BO+2D3w1tjD33xnwu2QlZ/371Hg+GbdY=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xbztI-0000000GYJz-3WoZ;
	Fri, 11 Dec 2026 15:38:26 +0300
Message-ID: <4d46cb27-8680-41a8-af96-e83102ced255@minlexx.ru>
Date: Fri, 11 Dec 2026 15:38:23 +0300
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
Subject: Re: [PATCH 05/10] arm64: dts: qcom: pm660: Add fuel gauge node
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-5-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-5-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09.12.2026 04:15, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add the full Gen3 fuel gauge node (fuel-gauge@4000) to PM660 including
> BATT_SOC, BATT_INFO, and MEM_IF register regions, all 16 hardware
> interrupts, and the RRADC batt-id and die-temp IIO channels.
> 
> 

Hi!

So I've tested this on sony-pioneer (Xperia XA2), with battery described
like this:

        /* Either tdk_4380mv or send_4380mv, both similar */
        battery: battery {
                compatible = "simple-battery";

                charge-full-design-microamp-hours = <3300000>;
                voltage-min-design-microvolt = <3400000>;
                voltage-max-design-microvolt = <4380000>;
        };

With your own provided test script [1], results are in [2]. Despite few
FAILs reported, it shows the correct capacity (the same number as
reported in android, if reboot to android recovery). Even after module
reload, despite these errors in dmesg coming from rradc:

   qcom-spmi-rradc 800f000.spmi:pmic@0:adc@4500: Channel '(null)' is not 
ready
   qcom-spmi-rradc 800f000.spmi:pmic@0:adc@4500: Battery ID conversion 
failed:-110

Not sure how to fully interpret your script's test failures, but it
seems to work fine, in general?

[1] https://paste.sr.ht/~okias/edb431cf55c45485e05371dca8acf5d297a09cc0
[2] https://paste.sr.ht/~minlexx/64e09cb3605a1076d508623ad83a6d42cab29a86

--
Regards,
Alexey Minnekhanov
