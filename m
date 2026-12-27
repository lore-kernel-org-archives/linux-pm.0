Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384379;
	b=U8fQgv5rvk6Ld/93uo3Gf62Tyr40SgRPxpoCznlGXjMzq3bPTl2N8RtvlVKRE18J5ajK
	 +M+XFHStD+OUGnWml/kvnPHmZJm7QCUj8o06ZsjpzbImv7QXb6hqY/xya31vIwJ6O2Ts6
	 2mtSo1T7LUHpjfuOeNms/2QSXRYQVEjKDQjsInuBX+0QH0cf113Tdc7Raus95PtULnFGU
	 6gltux1Tnoy1YIF0r8tV1q0MUZXXVbK7EicyTsF2yE9AXrQyONOHpnnyLYfUkQgtmcy27
	 CvyOLIwvQI0ktRoehq3AVjKmU1afjAqY7gVOE+N+YSoJIE4lGVWUl58op2XTYcsN9iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384379;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:User-Agent:
	 Reply-To:Subject:To:Cc:References:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=0K01HQVDWPxWYo3Gxi+VPYmicIPWioDM9votJ00BTDY=;
	b=wIIUucGbCgnh4u8XD/ldCYAyJTUZ5n84ktslwANV2Yi7ICNlWu/ksErIRjcjiJjojyIW
	 giUIbZ7sjoiw9z0XQ4ADBsl0rIzchWUG6/vnyPyzlE8YdcVRm/zPTJIdI4Wzz/JRf5QgE
	 RnHrUGmqsHbyQNlWx+2mh6RyupvN56q8QWCDUYy38U9iS7wZGhnGqN62vtc0I1MzIt6A2
	 0tFgRhxOFOSGUMY43pEU8L04euprmDijCj/lRmNQNOxL4D1c9Xepe4r0DIvr9xQkfcOZZ
	 9p0I5a4Knx5wd9B09kmvkKke6qgyp6wpuZtPvKB0KSECWAsWAPB5VK2v29Mm3CMMY6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8391F606A31A;
	Sun, 27 Dec 2026 15:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8391F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpgz7t1798384348t288ff4bb
X-QQ-Originating-IP: 0FBrjNfvKCAiaPfiuj8vlYmgb6qocD5DCLUJZvt8EHQ=
Received: from [127.0.0.1] ( [180.159.160.209])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 27 Dec 2026 23:12:26 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1158212647397977598
Message-ID: <764927FE16AEC66F+56b855f6-2180-42ae-a469-06e8f87f1f6d@radxa.com>
Date: Sun, 27 Dec 2026 23:12:24 +0800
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
Reply-To: sophon@radxa.com
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep the PCI0 BCM alive
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Georgi Djakov <djakov@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
 stable@vger.kernel.org
References: <20261227-x13s-reset-v1-1-a27450b61f62@oss.qualcomm.com>
From: Xilin Wu <sophon@radxa.com>
Organization: Radxa Computer (Shenzhen) Co., Ltd
In-Reply-To: <20261227-x13s-reset-v1-1-a27450b61f62@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OOCyznbq6KdUVhqGYAnHKNCdL0KijQ+OFITGWVu+Ud3DRQqwoQ2yWI0Z
	/aVfUN6uS3762TXS2DGZQ6WGwsETyDXPiQZuc03RY7ihn1TzcvdUFuyHL95yw29GgUDj1FR
	ncAUhPrJFNbrfRvZWz0AuveunYrQgq94JT+0CAIN8qpknIzWE5Ns4pboHmhHQAZ+rUCzrEA
	h3b8hOsvr9e2LT36471iAV8al7MhDUzI2GOqJUEhKL404wXvhsdYujnD/X5sbx5KzXMEWrv
	rDztSgzd6Cim8MLnhEs5WXNJKdQw74CqjVyV8bfBv5ODJn81VnGa5ubpySTVO6K4YtEe3af
	BAuw+y5lk+0+cfN1HwZsH0NjtTgsGo5c0K3ITwweo3wxvLoQLYqNZz+JY0F3CDD8dZ7gma2
	XRC4XweLAYPuMjRAGpE0QX1z+xPV5kYB0gMmJPoycb/F/vXZtqbTpAtbtg+IqSq4U5UWPbr
	iUXo6sA4rj3K/krfuRTFbRN4ru0GdyAZV7Jv4zSxvtHlUwO7auKdgRtIvrMEOLAbZ+XpQmZ
	5CAdUEsH+Cxv2suLqOiX6yAdVRD/K8NsxWlQxssPm8wkkKzYySIZ87N3hsj5MppZRLLhYox
	I3i8CUKoW8q1yaR1ABBwRqmN5CAVDMwyrxtmCc2hLQTbDSvW5Moi+pf4sT/8+i0+hWgZrGO
	0Tr0klAKsBwFb+8Afx79uWEhUIV8hexYYUPtS4n/+N33SUhyY+fVFlBKAkKrZe4xHweD+d9
	LMWzIyyWCrofXAMuvrxdgMJLdWnJaDjxbnoOP8bY67QHHvm/8fl7jTOA6l7CTSKde+BGdFE
	grdFUjCPjd7KgaUZX3VZ0w43m+v8ofOqjSVU27dY6ZlK1h20DVTQ9X+TBDKJ1h7NkZjp1Nz
	Ngmkntf2TgjKvFS06l1+GhhsfD18hXztDJGNvbuLueoTI8YaZVIEnI9OlyKjpr75kYoxDFJ
	Pj5nCmgb3/h9NOgj7YxzX2iuflYzaVyeH1iNORL+rMobRIjLqMMX0DGWC
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

On 12/27/2026 11:53 AM, Dmitry Baryshkov wrote:
> The Lenovo ThinkPad X13s resets when resuming from s2idle once the
> interconnect sync_state callbacks have run. Since commit 2cc0e7454c78
> ("PCI: qcom: Add D3cold support") the PCIe controllers drop their votes
> when the links enter D3cold. That leaves the PCI0 BCM without any vote,
> and the platform does not survive waking up with it off.
> 
> The problem stays hidden for as long as any interconnect consumer
> remains unbound, because the interconnect core then keeps its boot-time
> votes on all nodes. On the X13s it shows up as soon as a driver binds to
> the video codec.
> 
> Mark the BCM as keepalive, which provides necessary votes and still
> allows PCI0 to be turned off while the SoC sleeps.
> 
> Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Hi Dmitry,

Thanks for looking into this! I posted a patch addressing the same 
resume issue earlier this month [1], which includes the same PCI0 
keepalive change and also marks CN1 as keepalive. It received Tested-by 
tags from Jens, Eric and Clark on the X13s.

Have you found that keeping PCI0 alive alone is sufficient, without CN1?

[1] 
https://lore.kernel.org/r/20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com

-- 
Best regards,
Xilin Wu <sophon@radxa.com>
