Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.172.139.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523852;
	b=ZFqoib7/Fykn0q9E+tgbB7n6is3/Yo22+q5IPrDqxslxTZNBe2BQZU1DdK9V/y8REQ+/
	 VicZmQTpFGwS9dpeFgR43vFIiNN6WJ4G8L6JDKQzCoagJabp2coTKhIF3Ljugw8XdCE1F
	 DY/fXvI23rRNXGMSlVJBLK1nVbgkZc0hkyVbe8Oc+TBUvPEKUAilUoip/fl1gLb+eRvV6
	 iPLmncdCyYQgNL2Prxnd9YiC6XiFVQ+WU21CBTqLt5eG0AByuuZKyvbUDH/10kZ5548ZN
	 4n+PceVRJoV0AHlbE66rQ6pguMc4JbSKkc19nIMHdWwQjn29Jo4yGSFPXXiiqSVpN0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523852;
	h=DMARC-Filter:Received:X-Originating-IP:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=TGk84+ZeGbFiZ31dY94QlWOVBadHbwghcLtrXbZeA3I=;
	b=Y8wOaFCsBP0++YRE5n0wT6NEX7D6ivl8vjlzMQmbuMCpcRtIXBDTru4SFrw9tw8woYjv
	 E670FiggKVlu2pGA5ISNCjW9nxlvVPUAJYaS42yqHysW+B/5pqJyblB5iyPak4rpnePRQ
	 u+FxJYd4AUqhBkGJNDvv7zJsvj9iCfxjjSdVS5DYD+dQ3DSrUHJrOoZlUqCqzdkc1eYWi
	 2FLcjSHIKohtGbzyQ+KK7UMHxZI1i2+cW6AyDP99jukKbHDtifnsDPuMcOSeTVTcaP+QO
	 HyXI5CvmEIaYYng3zcR6QdSF5aCzmSdTu5AopkDCpxQxL2xwD1Agi3aVCeVzCcNUxDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hana.im;
	spf=pass smtp.mailfrom=hana.im;
	dkim=pass header.d=hana.im header.i=@hana.im header.a=rsa-sha256 header.s=fb8DECAB367D45E8C header.b=K700mTts;
	arc=none smtp.remote-ip=23.172.139.236
Received: from mail-139-mta236.mxyeet.net (mail-139-mta236.mxyeet.net [23.172.139.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B88C606A335
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 05:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B88C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hana.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hana.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hana.im header.i=@hana.im header.a=rsa-sha256 header.s=fb8DECAB367D45E8C header.b=K700mTts
Received: from eu1.workspace.org ([193.108.130.81] eu1.workspace.org)
 (Authenticated sender: smartermail.eu1@mxyeet.net)
 by mail-139-mta236.mxyeet.net (MailFilter Outbound) with ESMTPSA id 1a2c05fd4d1000dd64.019
 for <linux-pm@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 05:57:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=hana.im; s=fb8DECAB367D45E8C;
	c=relaxed/relaxed; t=1798523835;
	h=from:to:subject:mime-version:date:message-id;
	bh=TGk84+ZeGbFiZ31dY94QlWOVBadHbwghcLtrXbZeA3I=;
	b=K700mTts7OcxhhM6cEj7cxeSwOSlMIlV/yBjfHyMfn8tWYjrC9Nz6gKkEuFX3+QKe42cyMkYfUj
	ieoOJDpRFvUkSL8hGQZGphF8sFBPdTWggv/ul5fptl5C6BXSjEwMqEz8tftZIIhfNpOAoZJ+4F2Ak
	Xx0TXWeYFAsY6A/8M7hFhre194OaygH9db4r6RvBg0LHu/wsMcogNpJBqYlg4tbNs+MqDHt4aGglu
	RzzC+HJV4DJXbtXLvOUAIJ50Opbi7lBMtmO3nsYBN6RLJS21kd1xdZBxhYdjec6/EM0vRJqoBFc9l
	w746QPZxTn5aEzOKZ3To08zRpUCzRzlH9blw==
Message-ID: <17b71cd0-a553-4e66-bd55-fe4d2a4b31be@hana.im>
Date: Tue, 29 Dec 2026 13:54:33 +0800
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
Subject: Re: bitland-mifs-wmi: battery charge limit (command 0x10) on Xiaomi
 models
To: Anton Karasev <uselessfire@gmail.com>, qby140326@gmail.com,
 ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-pm@vger.kernel.org, sre@kernel.org, W_Armin@gmx.de, chris@miget.com,
 matias.civadda2342001@gmail.com, kento@kekto.ru, ilya.gladyshev@linux.dev,
 ericted8810@gmail.com, btx342@gmail.com, wleizc7319@gmail.com,
 wolf109909@outlook.com, vlku.milos.fun@gmail.com, i@rsplwe.com,
 bozhenpeng93@gmail.com, martiya.ar@gmail.com, aleksejirlik@gmail.com,
 zsanya322@gmail.com, nika@nikableh.moe, atomicus.xyz@gmail.com,
 1836949523@qq.com, jaojame6@gmail.com
References: <20261008-xiaomi-charge-limit-0x10-uselessfire@gmail.com>
From: LTSlw <ltslw@hana.im>
In-Reply-To: <20261008-xiaomi-charge-limit-0x10-uselessfire@gmail.com>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Anton,

On Thu, Oct 08, 2026, Anton Karasev wrote:

 > From anyone else, the part of WMAA that handles 0x10, or just
 > the model and BIOS version, would help [...]

On my REDMI Book Pro 16 2026 (TM2425), command 0x10/2 supports
charge thresholds from 40% to 90% in 10% increments. Code 4 writes
0x5A (90%) to EC offset 0xA7.

     DMI:     XIAOMI / REDMI Book Pro 16 2026
     Board:   TM2425 (V24D1)
     BIOS:    RMAPT6B0P0909 (05/22/2026)
     CPU:     Intel Core Ultra X7 358H
     Kernel:  7.3.11-zen1-2-zen

ACPI implementation
-------------------

The relevant method is \_SB.PC00.WMID.WMAA in SSDT25. The EC fields
are defined in the DSDT under \_SB.PC00.LPCB.Q_EC:

     OperationRegion (ERAM, SystemMemory, 0xFE0B0300, 0x0100)

SET 0x10/2 sets bit 0 of LONL (0xA4) and writes the threshold in
percent to HBDA (0xA7). Code 0 clears bit 0 and writes 100 to HBDA.

GET 0x10/2 returns 0 if bit 0 of LONL is clear. Otherwise, it maps
HBDA back to the corresponding level code.

     Code    Limit       HBDA
     0       disabled    0x64 (100)
     1       80%         0x50
     4       90%         0x5A
     5       70%         0x46
     6       60%         0x3C
     7       50%         0x32
     8       40%         0x28

According to the AML, unsupported codes leave both fields unchanged
and return an all-zero buffer. I did not test these on the hardware.

Hardware testing
----------------

I used acpi_call to invoke WMAA and read the EC fields directly.
With AC connected and the battery at 80%, I successfully set and
read back all seven settings in the following order:

     80% -> 90% -> 70% -> 60% -> 50% -> 40% -> disabled -> 80%

As on your TM2309, every SET reply contained only the return code
(00 80), with the remaining 30 bytes zero.

HBDA and the GET reply reflected the new setting immediately after
SET returned. On every transition, AFBC (0xA5) still held the
previous value at the first sample and matched HBDA by the next
sample, about 250 ms later.

I found no explicit writes to AFBC in the ACPI tables.

WMAA only modifies bit 0 of LONL, but bits 4 and 5 appear to be
updated asynchronously by the EC:

     Transition       Before    After SET    ~250 ms later
     80% -> 90%        0x31        0x31          0x21
     90% -> 70%        0x21        0x21          0x31
     40% -> disabled   0x31        0x30          0x00
     disabled -> 80%   0x00        0x01          0x31

LONL remained at 0x31 when lowering the threshold from 70% to 40%.

Raising the limit to 90% resumed charging, and lowering it to 70%
stopped charging. In both cases, BAT0/status changed between the
500 ms and 1 s samples.

The charge limit did not survive a reboot on my machine. I suspect
Xiaomi's PC Manager may reapply the setting on Windows, but I have
not verified this.

Other GET subcommands
---------------------

     0x10/1  returns SOH1
     0x10/3  returns 1 if ADPW < 100, otherwise 0
     0x10/4  reads SCOB
     0x10/5  maps OFBI values 0, 1, 2 to 2, 0, 1 respectively
     0x10/6  returns ADPW directly

I used ChatGPT to help analyze the ACPI tables, write the test
script and prepare this report. I ran all hardware tests myself.

I can provide the full ACPI dump and test logs off-list if useful.
I'd also be happy to test patches for this model.

Best regards,
LTSlw

