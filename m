Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911741;
	b=AA2+H1ZVwDe9cMb5YC6kRvc7OhS9E7iN+aze+ATrnvez0+0w9GGNw3r1mf6y4JialW2R
	 L1NrwyWX+BfJ8tcAhEroww6mTPB3uANMTLEJ1uWPc39jcaVhR/ZZUrA0OTc2CxufMgCl6
	 wBDLddSTbVwdrIaHPo5+oHlC1OQHrzQ/Shj3GCN7Y6haB+4mo7fNBigM7KCAf9vj6vPjv
	 ac4oXcJ01fkIQsK9zD3HjsxR4gFfv1WbFNX9QT1PoGJUDOFfjiCzNi0aEJz6K28wcFQtK
	 IKb4QSNe2zkmdGp7zp1RXeGxH+0hUtY22BxN/bLHWrgRRqoYODQkiWJqLekDmH8q7xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911741;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BCdCNh6DACImuq7XesKKUQUp9/UpmwJM7OnJMlaV2l0=;
	b=lm3lEiu/cNUU80lXhSOTla0Ge/5Q8FtbgKOQCMpyZBpjYH15C+WmGu7qOLWGmRYpWE/R
	 UTFrjx16EVgzDcQF9h0paAN8B+dk1R2ZVnPTi6fld6NTTxOyzJMt8/BWSHRctZvgRswxV
	 mvjT/1ecr2skG/0r3N+OiGHSO0Cqe5CKXv13oDEix7N3BtWXqlppvb4tNIlJzmF3RGH7j
	 Pngb5wRzLygWxbEjR1s5JMFpqEw8m6GWUlCsx0ToTcT6b5iy+20FMh0K2Dwkenf5Xn16q
	 +ldbFaYROESJjmVf8nMuO3TDTC9V++5cBGTCtlf0yw6qtrNIlJbSYKNO7xH1pg6c5jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCTpPolJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19413606A327;
	Thu, 10 Dec 2026 14:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCTpPolJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C92811F00936;
	Thu, 10 Dec 2026 14:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911740;
	bh=BCdCNh6DACImuq7XesKKUQUp9/UpmwJM7OnJMlaV2l0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MCTpPolJQo6l4KaWc9zroI5hNi3zXCCG9pxN/ijCEjyV2nFPw63es/yiu36aT2Qql
	 V5YSKQw8eBhv567pvbbvVaofXtBfu9LqauN+UpTyswrjCIizVxZ/95V2cEdM7B/AbV
	 H40lUsoLr1TV8K4DUEwtbxBe5+43OoBTVLBU+Anq+nwi6R1zSg7mIaitkf6Xu0KmmM
	 tfu3S3ZuWMDI7dQaEYkYiN6LxxJCeX4I+BtUXsHBKmLfgOJB8DsA50MwcXHck1IAjj
	 m9ImxgKoD3lWZ0V46cy7742+qdEFMwqt6dvA4aU19qU6maRgC69E57yXklZEsIdeHc
	 /g0Hhrv2by3BQ==
Message-ID: <9769e77a-2d00-424c-a131-b1295dc31f37@kernel.org>
Date: Thu, 10 Dec 2026 14:08:55 +0000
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
Subject: Re: [PATCH v2 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
 Georgi Djakov <djakov@kernel.org>, linux-pm@vger.kernel.org,
 linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
 <bf1acd88-83bf-4c33-aa81-d38ac66285b8@kernel.org>
 <VhaApUrTce8IjChhMNRVhH2euM4RlULBcJDzeapZYpBbqGBMbQ9DNe38EDmmJZsiPXlPv18KtXaF9lCjxCFMtQ==@protonmail.internalid>
 <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 10/12/2026 13:33, Atanas Filipov wrote:
> On 12/4/2026 2:25 PM, Georgi Djakov wrote:
>> Hi Atanas,
>>
>> On 12/4/26 9:53 AM, Atanas Filipov wrote:
>>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>>> aggregated votes, and the rail level through an OPP table.
>>>
>>> On every runtime resume the driver writes the static QoS settings and
>>> enables the camera NoC error interrupt.
>>>
>>> Signed-off-by: Atanas Filipov<atanas.filipov@oss.qualcomm.com>
>>> ---
>>>    drivers/media/platform/qcom/Kconfig           |   1 +
>>>    drivers/media/platform/qcom/Makefile          |   1 +
>>>    drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>>    drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>>    .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 670 ++++++++++++++++++
>>>    .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 127 ++++
>>>    include/media/qcom-cam-icc.h                  |  26 +
>>>    7 files changed, 843 insertions(+)
>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/Kconfig
>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/Makefile
>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-
>>> core.c
>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-
>>> core.h
>>>    create mode 100644 include/media/qcom-cam-icc.h
>>>
>> This is an interconnect provider with bindings under bindings/
>> interconnect/, but
>> you put it in drivers/media/platform/qcom/, why? Maybe you should move
>> it to
>> drivers/interconnect/qcom/
>>
> Agreed. v3 will move the driver to drivers/interconnect/qcom/, with one
> data file per SoC.

BTW what's the test metric for this driver ? I'll be testing it so I'm 
wondering what you're proposing a pass/fail criteria for it.

---
bod
