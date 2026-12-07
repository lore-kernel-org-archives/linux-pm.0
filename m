Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685235;
	b=dyj0y0Ot+YzrASypmN8eZHnu8CxZMs9U5Whm85EYPHLNmvLnMbI2aO/FCeJ0D3nFvcls
	 ioxQm1TB3nJn8a3/qboXn7h3wL/iUT1srCDuU6V02AzGZo038nm15u2hUN5U2HD5bBJx2
	 RtD2biLP4e82zWLE5/XthktJpq3BlH2BtNyC/GqRKZRGwcQViTuExJiT7j44XNvPifri2
	 tNY2VdELTCQNkqCVEQdaR9E2LSQBozA6RLal85O5zCMu5LS+YJBe8yitVPlwTJWKJ5DKy
	 /HbFrxvz9MkwBGzH8PTQ2RgU+ik1aWfiUZssnVUtxSyOJ11L0YyBsr9GhTVNm+it7pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Content-Language:
	 To:Cc:From:Subject;
	bh=Jik4ooqkxSPtmIE18lg96Ds7CTCkJvlyQzo9hJ6E6oE=;
	b=0AE5/7LDKM1eyKP+qTPM4HL3x8g+nutFeo1ZPQA+IgVf9rW7OAvw680heqGJFEeB4rsm
	 7MMrFKfRgb2rPTbpeBfEXAwF7T/FH5WIbGmFa9muQ9HsNnnjDa4OQ2LwLhiNno1ZgRAnx
	 yiYWhfXYJqvPTdkr8wcLOKj8pmBbZJD9DKubhhIHOX/eTBzwV2xqP+9Y+ZSq/LnUcu+ai
	 OiDyMqYtjQ8HDKTa7ALcB24utFNo7C/y5tisRujcXoijuF9oxc13fbp1MJnEaxAZfFN/s
	 jmA6bOCncLfENuZoSXvgYzQLFKaXZ5KylGwr/rmiUXgAJ1u/MkoxCJsbNJHvwiiwkDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=S7wbZqPZ;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1935606A32D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 23:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1935606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=S7wbZqPZ
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-49429181ce9so2250216fac.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 15:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796685234; x=1797290034; darn=vger.kernel.org;
        h=subject:from:cc:to:content-language:user-agent:mime-version:date
         :message-id:content-type:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jik4ooqkxSPtmIE18lg96Ds7CTCkJvlyQzo9hJ6E6oE=;
        b=S7wbZqPZP9AUSlkpnEQi3wsG+aaLYpiwNvQc1LKOGZcbrW/N+TufPDGLWc3JQVzBAY
         /gVwtPpU2Kz9fdg/pagd7qKZp95t1zTmKWr7HDXU2cEYxB9+EF3MFSPXWjpnkcu3g8VJ
         srS9ck+ERRXfZ1lq4tfLjb72NPSFSmkFHCQpg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685234; x=1797290034;
        h=subject:from:cc:to:content-language:user-agent:mime-version:date
         :message-id:content-type:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jik4ooqkxSPtmIE18lg96Ds7CTCkJvlyQzo9hJ6E6oE=;
        b=C/4ndEMabdTnWWSjORYHHT8VhPiTfQOUZZqzDI8HyPLnIi9GNQRrKdRtCh5ZLQS8mn
         T0DWbNLWi0leWTK0UI5VACDDYsC0rSFzo4xcq6DDulRlpwglEVqmQoTFl8X87AOWwHTo
         CEjg0+Z1+vFpNFKklhvYdjWR+Kdj5r6nskxbsdUaXP4YEPZHoxnLeXvz4zDciUq9Znsz
         pVllQTrGIB0Tlpm/lt2MWjEn3LTzRNY5zuYNjI6BLaYiOH9VBabH1/BNkF5uKIyyHTzI
         f8KhvCKZBR5ygGddkwE1QlCJXWYmH7FGAsSxZQfsemHIRv3y0XbqS6Vmtg+XRNHHb1KL
         eFyQ==
X-Forwarded-Encrypted: i=1; AL+hErHw/j1x+BkiisC6xcKP9WJK4mPcDySDdz5O7eHDKdP1Me7DO7MMOgXb86SiYN4P7/whDQSKZFhMJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGuN/sthqIjxs3LxeV0JcYr//PkXcrqKC3hSkXpNtEcSS7jGsms
	BA3NCnFXCTlLfJvFVZnHQA/tAysCOwr0P8F0nenjqcc0/4bonqdxPOdhlqgYcm2viCM=
X-Gm-Gg: AZFdTZdhmDDQX9OVHQpP2RjnvpXgD0a+x1tL/tBSgmXdCCBjUoxs/8fxW67+Id+0CAf
	nL9gcz0zFK3TpLNpVcv8p9W8tICLXOD2im//q1A78w7xA4etKsWinRmtVmfQajh7EC2FEvjktKB
	OKonEA0OzYg9DC6jtpM8ukCDYpl2ALvfF3Fw77q2T2eZtElrIk26wpAfwphFzu2h0FJR6ZVRDw3
	tr+fwOG1nzvdBzMETCbUii69krjDYxr0KTqs4VkSohaEDixAzKRkQrBbWN+DLN4vvCX3Km/A0Fd
	mhgdsl6XdudZTw7NRvlLRo6OuX+lbybGrfCxM/RcpsO1xlpbEbdjKfFYdqNkBxKdW7bTF4mFqWN
	kPssE5WH27ddoQ0P4MBVEgNqE7SaTvqAGAOZ6IlyiuYDLx33jrlti37V0eTJ/sriqGVesRsSNsO
	Xw5cznWxzHogdgvjEXVsV8IUccHcr/56fJcnQxvZKmOT2Pd2uULPXz6zPaFyL5KAVEl1g2eFQ7H
	H2QcMUTZVD/cO1h7opP32krRNZd3wmcLZHVWUFeVImiYAWqKGvyrD+Vdy7DqSrcJ2okB7njSV0z
	niegwXLiJNTYOmxRPkwvQGxUQ8/4l2pnhXpKDJYgh5rx2J8j8VmDT0TiUQ==
X-Received: by 2002:a05:6870:911f:b0:4ad:99e9:d86 with SMTP id 586e51a60fabf-4e3d111fd10mr10666918fac.8.1796685233655;
        Mon, 07 Dec 2026 15:13:53 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f11csm9197281fac.4.2026.12.07.15.13.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 15:13:52 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------2LgTEBmtqOQ5yz6UNfuRlogk"
Message-ID: <05455f0f-d86b-4a67-844b-5dd364dbedc3@linuxfoundation.org>
Date: Mon, 7 Dec 2026 16:13:50 -0700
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
Content-Language: en-US
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>, shuah <shuah@kernel.org>,
 "John B. Wyatt IV" <jwyatt@redhat.com>, John Kacur <jkacur@redhat.com>,
 Thomas Renninger <trenn@suse.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux PM <linux-pm@vger.kernel.org>
From: Shuah Khan <skhan@linuxfoundation.org>
Subject: [GIT PULL] cpupower fixes update for Linux 7.5-rc1

This is a multi-part message in MIME format.
--------------2LgTEBmtqOQ5yz6UNfuRlogk
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Rafael,

Please pull the cpupower update for Linux 7.5-rc1.

Fixes to build failure using musl failure by including stdint.h for
int64_t in the CPPC helper and a use-after-free and stale limits in
frequency-set code path.

diff is attached.

thanks,
-- Shuah

----------------------------------------------------------------
The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   git://git.kernel.org/pub/scm/linux/kernel/git/shuah/linux tags/linux-cpupower-7.5-rc1

for you to fetch changes up to 4dc30570ed7d65a13bb68048ae3a3451265b6533:

   cpupower: Include stdint.h for int64_t in the CPPC helper (2026-11-23 14:00:23 -0700)

----------------------------------------------------------------
linux-cpupower-7.5-rc1

Fixes to build failure using musl failure by including stdint.h for
int64_t in the CPPC helper and a use-after-free and stale limits in
frequency-set code path.

----------------------------------------------------------------
Florian Fainelli (1):
       cpupower: Include stdint.h for int64_t in the CPPC helper

Lukas Beckmann (1):
       cpupower: fix use-after-free and stale limits in frequency-set

  tools/power/cpupower/utils/cpufreq-set.c  | 15 +++++++++++----
  tools/power/cpupower/utils/helpers/cppc.c |  1 +
  2 files changed, 12 insertions(+), 4 deletions(-)
----------------------------------------------------------------
--------------2LgTEBmtqOQ5yz6UNfuRlogk
Content-Type: text/x-patch; charset=UTF-8; name="linux-cpupower-7.5-rc1.diff"
Content-Disposition: attachment; filename="linux-cpupower-7.5-rc1.diff"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL3Rvb2xzL3Bvd2VyL2NwdXBvd2VyL3V0aWxzL2NwdWZyZXEtc2V0LmMg
Yi90b29scy9wb3dlci9jcHVwb3dlci91dGlscy9jcHVmcmVxLXNldC5jCmluZGV4IDA2Y2Q0
YjI4MDEzMi4uMDgwOGYxZjM4NGI1IDEwMDY0NAotLS0gYS90b29scy9wb3dlci9jcHVwb3dl
ci91dGlscy9jcHVmcmVxLXNldC5jCisrKyBiL3Rvb2xzL3Bvd2VyL2NwdXBvd2VyL3V0aWxz
L2NwdWZyZXEtc2V0LmMKQEAgLTE0NCw2ICsxNDQsNyBAQCBzdGF0aWMgdW5zaWduZWQgbG9u
ZyBzdHJpbmdfdG9fZnJlcXVlbmN5KGNvbnN0IGNoYXIgKnN0cikKIHN0YXRpYyBpbnQgZG9f
bmV3X3BvbGljeSh1bnNpZ25lZCBpbnQgY3B1LCBzdHJ1Y3QgY3B1ZnJlcV9wb2xpY3kgKm5l
d19wb2wpCiB7CiAJc3RydWN0IGNwdWZyZXFfcG9saWN5ICpjdXJfcG9sID0gY3B1ZnJlcV9n
ZXRfcG9saWN5KGNwdSk7CisJc3RydWN0IGNwdWZyZXFfcG9saWN5IHRlbXBfcG9sOwogCWlu
dCByZXQ7CiAKIAlpZiAoIWN1cl9wb2wpIHsKQEAgLTE1MiwxNSArMTUzLDIxIEBAIHN0YXRp
YyBpbnQgZG9fbmV3X3BvbGljeSh1bnNpZ25lZCBpbnQgY3B1LCBzdHJ1Y3QgY3B1ZnJlcV9w
b2xpY3kgKm5ld19wb2wpCiAJfQogCiAJaWYgKCFuZXdfcG9sLT5taW4pCi0JCW5ld19wb2wt
Pm1pbiA9IGN1cl9wb2wtPm1pbjsKKwkJdGVtcF9wb2wubWluID0gY3VyX3BvbC0+bWluOwor
CWVsc2UKKwkJdGVtcF9wb2wubWluID0gbmV3X3BvbC0+bWluOwogCiAJaWYgKCFuZXdfcG9s
LT5tYXgpCi0JCW5ld19wb2wtPm1heCA9IGN1cl9wb2wtPm1heDsKKwkJdGVtcF9wb2wubWF4
ID0gY3VyX3BvbC0+bWF4OworCWVsc2UKKwkJdGVtcF9wb2wubWF4ID0gbmV3X3BvbC0+bWF4
OwogCiAJaWYgKCFuZXdfcG9sLT5nb3Zlcm5vcikKLQkJbmV3X3BvbC0+Z292ZXJub3IgPSBj
dXJfcG9sLT5nb3Zlcm5vcjsKKwkJdGVtcF9wb2wuZ292ZXJub3IgPSBjdXJfcG9sLT5nb3Zl
cm5vcjsKKwllbHNlCisJCXRlbXBfcG9sLmdvdmVybm9yID0gbmV3X3BvbC0+Z292ZXJub3I7
CiAKLQlyZXQgPSBjcHVmcmVxX3NldF9wb2xpY3koY3B1LCBuZXdfcG9sKTsKKwlyZXQgPSBj
cHVmcmVxX3NldF9wb2xpY3koY3B1LCAmdGVtcF9wb2wpOwogCiAJY3B1ZnJlcV9wdXRfcG9s
aWN5KGN1cl9wb2wpOwogCmRpZmYgLS1naXQgYS90b29scy9wb3dlci9jcHVwb3dlci91dGls
cy9oZWxwZXJzL2NwcGMuYyBiL3Rvb2xzL3Bvd2VyL2NwdXBvd2VyL3V0aWxzL2hlbHBlcnMv
Y3BwYy5jCmluZGV4IDM0OTNjZTg1NTFlYS4uZTBlOTc4NGZlNTg5IDEwMDY0NAotLS0gYS90
b29scy9wb3dlci9jcHVwb3dlci91dGlscy9oZWxwZXJzL2NwcGMuYworKysgYi90b29scy9w
b3dlci9jcHVwb3dlci91dGlscy9oZWxwZXJzL2NwcGMuYwpAQCAtMSw2ICsxLDcgQEAKIC8v
IFNQRFgtTGljZW5zZS1JZGVudGlmaWVyOiBHUEwtMi4wCiAKICNpbmNsdWRlIDxzdGRpby5o
PgorI2luY2x1ZGUgPHN0ZGludC5oPgogI2luY2x1ZGUgPGVycm5vLmg+CiAjaW5jbHVkZSA8
c3RkbGliLmg+CiAjaW5jbHVkZSA8c3RyaW5nLmg+Cg==

--------------2LgTEBmtqOQ5yz6UNfuRlogk--
