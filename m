Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=69.72.42.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559531;
	b=MzYibjhYB3zvtfX7Hm9hpKDSZrQCh6jMeXz2tDo/hkAmVM1l1z1sTnEgZhMWIaZlTCzn
	 fv5cRO8hvSheLIN9XTn9QSAqmjv2ei37ymEwhY+J3EE5SX3x/td0/xC5jY4KRh1qay8lJ
	 b82iEZ2llRkzbVI/hR1c1QABpEL7NkE4Qz/BIR6SDakCA4jS9wWufg0OnI3vA9yxViqyb
	 65HvpEa4iFxcBgclvnmGC8Ly3w2kNJdIl6PmpmWLJ2jASSt0oNOaVESeg8xi+fUoU+2qi
	 IuYdexhMfy31lxm8y7aoZ9gx6C/vUyhbB+nWL0OA/Wr7U/EqgliydYGzEvtnAgpxl9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559531;
	h=DMARC-Filter:DKIM-Signature:X-Mailgun-Sid:Received:
	 X-Mailgun-Sending-Ip:Sender:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=N1b2knRFSlX6Rb+EbN9MKQ7yotMd3qG1arAycKisIuI=;
	b=AYqaWNyRRzaH/Ksi0ogWelSUSvrS+ic/LbuNItuPT86GMr10tFf94VdSBowl2w7igfTQ
	 Xpw1iaKNwxU6Fggj33iXjZX2E8JRygIfEVrD74A7UCdY6yo5CUWKz/T0pNyZdakkaxKwW
	 WciriWx4c3oQXeYQjKOw03kCEYpIK10598y2cg7r7T831XN7jLDbJWTGR5kIttCH64DcU
	 PUZaJRSsfRA9BrDTDEVM1AzEKjTVPBthl1Zh6YFZwgUYQaKmBxqO1om2eeWrui/NUDZc5
	 elE836ZTEeuDZGdRq4E5gvz1+AmAXGxG5JsPWd7z51zitTmXt85gOkX32Duk/9hjg1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=elijahmock.com;
	spf=pass smtp.mailfrom=elijahmock.com;
	dkim=pass header.d=elijahmock.com header.i=@elijahmock.com header.a=rsa-sha256 header.s=k1 header.b=xhzaynNP;
	arc=none smtp.remote-ip=69.72.42.10
Received: from v510.v51e342bd.use4.send.mailgun.net (v510.v51e342bd.use4.send.mailgun.net [69.72.42.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DBEB7606A696
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 02:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBEB7606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=elijahmock.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=elijahmock.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=elijahmock.com header.i=@elijahmock.com header.a=rsa-sha256 header.s=k1 header.b=xhzaynNP
DKIM-Signature: a=rsa-sha256; v=1; c=relaxed/relaxed; d=elijahmock.com; q=dns/txt; s=k1; t=1797559529; x=1797566729;
 h=Content-Type: Content-Transfer-Encoding: MIME-Version: References: In-Reply-To: Message-ID: Date: Subject: Subject: Cc: To: To: From: From: Sender: Sender;
 bh=N1b2knRFSlX6Rb+EbN9MKQ7yotMd3qG1arAycKisIuI=;
 b=xhzaynNPAfsgj8wE43FGshDmHj/zig4Qks0SeplxYzkZVE029HdSh+InkaaLRkrYu1gerNwSe9efUq+mDK72L/LOg3aMOaZJ6pXFT6yA4xoAGwbJ3I4+Nf4PdsYvCTkb0He1FZJJKHY8n9JH5Z93QsjdVT4Ppet7ptLctcbZzic=
X-Mailgun-Sid: WyI2NDkxNiIsImxpbnV4LXBtQHZnZXIua2VybmVsLm9yZyIsIjM3ZTE3YWMiXQ==
Received: from mentatl04-3.localnet (syn-065-025-192-120.res.spectrum.com
 [65.25.192.120]) by
 674dbb4a01ce1b47e0409d5e769adc44054f78c97223e94877a71182a172cc30 with SMTP id
 6b2494e975200815c1c3d097; Fri, 18 Dec 2026 02:05:29 GMT
X-Mailgun-Sending-Ip: 69.72.42.10
Sender: elijah@elijahmock.com
From: Elijah Mock <elijah@elijahmock.com>
To: Linux ACPI <linux-acpi@vger.kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject:
 Re: [PATCH v1 00/14] ACPI: PM: Fixes and cleanups related to power resources
Date: Thu, 17 Dec 2026 20:05:09 -0600
Message-ID: <YAiCx5KcRYuU4ZVO614oVA@elijahmock.com>
In-Reply-To: <5127992.GXAFRqVoOG@rafael.j.wysocki>
References: <5127992.GXAFRqVoOG@rafael.j.wysocki>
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

On Tue, 15 Dec 2026 20:29:20 +0100, Rafael J. Wysocki wrote:
> Hi All,
> 
> This series fixes several issues, mostly related to processing
> malformed ACPI objects and handling other AML defects, and cleans up
> some dusty pieces of the power resource handling code.

Do you want me to rebase my patch [1] to v5 on top of your series?
I notice you have the same logic in 01/14.

[1] https://lore.kernel.org/linux-acpi/20261213034713.7552-1-elijah@elijahmock.com/

Elijah


