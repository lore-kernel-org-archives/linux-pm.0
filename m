Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514150;
	b=aMX2XNuzTb9lPbdxg0T1rMFbfrdbGANgqbmXM9o30qT1KUQSzXoR7KmpD8JQarcvYr6I
	 Q/A1kl9SCNdwxGvseADZqtIey/PlmgZbz8XK+MYTFkcfmv3ywsILA3RUPvJz37WUkysgD
	 MLFu2isQQQhGU/Cd4L9Ro8BfblTYrU8YIm4Xkym0oaIp8EpSh5KrXU8RRWqEi3Z52zMb/
	 U3lFgOLRU6j/dSHzVMHRtETclulJTvBsxtzHFlMNpPoXy4Yb+9xfezTrGOgLI4ymPRRm7
	 7p5b/pJuMPw8U+xfVm6sSmWhzf03w5VdtpVRxdQc+yFPgytvrCUpsQ6aAETL9Ilx8Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514150;
	h=Received:DKIM-Signature:Content-Type:Message-ID:Date:MIME-Version:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To;
	bh=mhpapJj6GLKLrXK1CE20SddtPWfMfvJbTKJMc9CwsBY=;
	b=xlNldxIZT/orit5TPO8kH9xq+sl+YlzNRM3d5uBx2Iol11TyGP7Laln6wd4nVqDGFg0f
	 26ZlXQuE4DzSL76cGzjtn3RkEOI7rU4P6I6y0vBfEKhfmRtRrauYvO+h4DNACLNrsxgCl
	 eEULoHjGSoTa3d9+MUsmDd65y9dnu2JuyQ9HIWLxPZl0LXduLvg3p39uLAckPLhKZcKJO
	 W0/JGDDN4Zd19e8C4g7ttTYP2OmmdfjLVzrFtvik1lH5YrHdityLc3ZhyOswokhMZDBA0
	 kUwPTyc2bo/rtLPDkxX3ZCE6olpgLVvQPMcjAH0jHlI66zpk3iyxSoDu6OxK1lJ6Xag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHzr8Hk3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496EC606A323;
	Thu, 17 Dec 2026 13:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHzr8Hk3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 664EE1F01565;
	Thu, 17 Dec 2026 13:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514150;
	bh=mhpapJj6GLKLrXK1CE20SddtPWfMfvJbTKJMc9CwsBY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DHzr8Hk3ulK16Yd9uciuf2UrygC8u0pQoTNtV/+0UXYqr7j0NnP+7rMkV+cXtRjbl
	 UrnupNz7nfO0fTmAUCWpuv7hzaoxHpAK14P+7FXwYg45nndpvpSbZplg6JAqPIX3ea
	 UuqoOyjgbJEUH1bNiCMqhUoR9rH262bkubaJQU5ECEr35301uIu1tfU8zvBC2TmBHT
	 NBxvww2xWfzOnm42/xM7DaPHaibQGFCQp7FNeiKw4UkTOFVrTVxlT0zXadyoaDcA4i
	 zKbs0GTvWIJsMC+bfPwRycMLFD5aIkGy4hE7Nq5t7jkA3sP7SmyvNd7Wy/7HwYHSDB
	 PJqx6UuDWSFLQ==
Content-Type: multipart/mixed; boundary="------------PBAqTLlhRfNAjqiw2vjusvvE"
Message-ID: <70034779-ba76-4797-ab19-aa464fed68f0@kernel.org>
Date: Thu, 17 Dec 2026 14:29:04 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: German Pacenza <germanp1982@gmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
 regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info>
 <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
 <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
 <56abfef7-b463-4800-97dc-f6f53204206c@kernel.org>
 <CAMkDn1=U0uMOODsjPz6q9rJUV1ezFtuvaBEpLbAGT2pyHYUNPQ@mail.gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <CAMkDn1=U0uMOODsjPz6q9rJUV1ezFtuvaBEpLbAGT2pyHYUNPQ@mail.gmail.com>

This is a multi-part message in MIME format.
--------------PBAqTLlhRfNAjqiw2vjusvvE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17-Dec-26 13:40, German Pacenza wrote:
>> Hi German, sorry for the late reply.
>>
>> Thanks for this. One last check - could you run the following commands on the bad kernel
>> and the reverted kernel?
>>
>> grep . /sys/bus/hdaudio/devices/*/power/control /sys/bus/hdaudio/devices/*/power/autosuspend_delay_ms
>> dmesg | grep -iE 'hda|snd|reconfig'
>> cat /sys/module/snd_hda_intel/parameters/power_save
>>
>> Thanks!
> 
> Sure:
> 
> ------------------------------------------------------------------------------------------------
> GOOD 7.3.9 (from manjaro)
> 
> $ grep . /sys/bus/hdaudio/devices/*/power/control
> /sys/bus/hdaudio/devices/*/power/autosuspend_delay_ms
> /sys/bus/hdaudio/devices/hdaudioC0D0/power/control:auto
> /sys/bus/hdaudio/devices/hdaudioC0D0/power/autosuspend_delay_ms:10000

Excellent. This narrows it down to the behaviour of the sound/hda, as autosuspend
is configured on the child codec device and the codec driver can be unbound and
rebound via sysfs - which causes pm_runtime_reinit() to be called - only for it
to re-enable runtime PM without re-enabling autosuspend.

I've attached a patch that should resolve this issue, can you please test it?
If all goes well I'll send it to the sound subsystem.

Thanks.

-- 
Kind regards,
Joshua Crofts
--------------PBAqTLlhRfNAjqiw2vjusvvE
Content-Type: text/plain; charset=UTF-8; name="sound_autosuspend_fix.patch"
Content-Disposition: attachment; filename="sound_autosuspend_fix.patch"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL2luY2x1ZGUvc291bmQvaGRhX2NvZGVjLmggYi9pbmNsdWRlL3NvdW5k
L2hkYV9jb2RlYy5oCmluZGV4IGM3ZjI5YWQ2NGUwMi4uMWE2MDk2ODM5NTBjIDEwMDY0NAot
LS0gYS9pbmNsdWRlL3NvdW5kL2hkYV9jb2RlYy5oCisrKyBiL2luY2x1ZGUvc291bmQvaGRh
X2NvZGVjLmgKQEAgLTI1Myw2ICsyNTMsNyBAQCBzdHJ1Y3QgaGRhX2NvZGVjIHsKIAl1bnNp
Z25lZCBpbnQgZHVtcF9jb2VmOjE7IC8qIGR1bXAgcHJvY2Vzc2luZyBjb2VmcyBpbiBjb2Rl
YyBwcm9jIGZpbGUgKi8KIAl1bnNpZ25lZCBpbnQgcG93ZXJfc2F2ZV9ub2RlOjE7IC8qIGFk
dmFuY2VkIFBNIGZvciBlYWNoIHdpZGdldCAqLwogCXVuc2lnbmVkIGludCBhdXRvX3J1bnRp
bWVfcG06MTsgLyogZW5hYmxlIGF1dG9tYXRpYyBjb2RlYyBydW50aW1lIHBtICovCisJdW5z
aWduZWQgaW50IHVzZV9hdXRvc3VzcGVuZDoxOyAvKiByZXN0b3JlIGF1dG9zdXNwZW5kIG9u
IHJlYmluZCAqLwogCXVuc2lnbmVkIGludCBmb3JjZV9waW5fcHJlZml4OjE7IC8qIEFkZCBs
b2NhdGlvbiBwcmVmaXggKi8KIAl1bnNpZ25lZCBpbnQgbGlua19kb3duX2F0X3N1c3BlbmQ6
MTsgLyogbGluayBkb3duIGF0IHJ1bnRpbWUgc3VzcGVuZCAqLwogCXVuc2lnbmVkIGludCBy
ZWxheGVkX3Jlc3VtZToxOwkvKiBkb24ndCByZXN1bWUgZm9yY2libHkgZm9yIGphY2sgKi8K
ZGlmZiAtLWdpdCBhL3NvdW5kL2hkYS9jb21tb24vY29kZWMuYyBiL3NvdW5kL2hkYS9jb21t
b24vY29kZWMuYwppbmRleCBlMzY3Y2MxYzZlNzguLjI5NmU5MjNmYTM0ZiAxMDA2NDQKLS0t
IGEvc291bmQvaGRhL2NvbW1vbi9jb2RlYy5jCisrKyBiL3NvdW5kL2hkYS9jb21tb24vY29k
ZWMuYwpAQCAtODE4LDYgKzgxOCwxMCBAQCB2b2lkIHNuZF9oZGFfY29kZWNfcmVnaXN0ZXIo
c3RydWN0IGhkYV9jb2RlYyAqY29kZWMpCiAJCXJldHVybjsKIAlpZiAoZGV2aWNlX2lzX3Jl
Z2lzdGVyZWQoaGRhX2NvZGVjX2Rldihjb2RlYykpKSB7CiAJCXNuZF9oZGFfY29kZWNfZGlz
cGxheV9wb3dlcihjb2RlYywgdHJ1ZSk7CisKKwkJaWYgKGNvZGVjLT51c2VfYXV0b3N1c3Bl
bmQpCisJCQlwbV9ydW50aW1lX3VzZV9hdXRvc3VzcGVuZChoZGFfY29kZWNfZGV2KGNvZGVj
KSk7CisKIAkJcG1fcnVudGltZV9lbmFibGUoaGRhX2NvZGVjX2Rldihjb2RlYykpOwogCQkv
KiBpdCB3YXMgcG93ZXJlZCB1cCBpbiBzbmRfaGRhX2NvZGVjX25ldygpLCBub3cgYWxsIGRv
bmUgKi8KIAkJc25kX2hkYV9wb3dlcl9kb3duKGNvZGVjKTsKQEAgLTM0NDcsMTIgKzM0NTEs
MTQgQEAgdm9pZCBzbmRfaGRhX2NvZGVjX3NldF9wb3dlcl9zYXZlKHN0cnVjdCBoZGFfY29k
ZWMgKmNvZGVjLCBpbnQgZGVsYXkpCiAJCWRlbGF5ID0gMzAwMDsKIAogCWlmIChkZWxheSA+
IDApIHsKKwkJY29kZWMtPnVzZV9hdXRvc3VzcGVuZCA9IDE7CiAJCXBtX3J1bnRpbWVfc2V0
X2F1dG9zdXNwZW5kX2RlbGF5KGRldiwgZGVsYXkpOwogCQlwbV9ydW50aW1lX3VzZV9hdXRv
c3VzcGVuZChkZXYpOwogCQlwbV9ydW50aW1lX2FsbG93KGRldik7CiAJCWlmICghcG1fcnVu
dGltZV9zdXNwZW5kZWQoZGV2KSkKIAkJCXBtX3J1bnRpbWVfbWFya19sYXN0X2J1c3koZGV2
KTsKIAl9IGVsc2UgeworCQljb2RlYy0+dXNlX2F1dG9zdXNwZW5kID0gMDsKIAkJcG1fcnVu
dGltZV9kb250X3VzZV9hdXRvc3VzcGVuZChkZXYpOwogCQlwbV9ydW50aW1lX2ZvcmJpZChk
ZXYpOwogCX0K

--------------PBAqTLlhRfNAjqiw2vjusvvE--
