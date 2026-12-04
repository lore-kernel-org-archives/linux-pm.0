Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395550;
	b=TI8ap1Wg+pmlhsbi6OppO4j9xwj0I0e9dBOwZOiTAHQq63D/liPc3ca7qM3bFZIp7HKk
	 vlQtaQybnaMozfigDaWwMPagPNLEYNhc3ASKr/t/E6H1BooVKR9OaNZFRn9cF7CwOJOfZ
	 HQy6A8CAdPoUvZU5ViHHudL6oTY3pmZpH6FThLg8YcCp6xO+RYSagES3PErD4Xp6CayhF
	 rbpmxBU1BYGwpOn8Npk7deVimazJArmnnh6jmGtxPl8L3dGwI3cDRJbydFfCmeDv5xaFl
	 kSc+atEqvZzbZ5qxWHDwzd6LctjMEddWpYNrfheK03jaYV+PMwcW2EiMvtISEfjN/gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZAeVVCmuccBNvScL2KRDhaw1KcgbVC88vo3d8RdmBgo=;
	b=ciGxA6msp8mKJmS3FlGAEGBEfx+c9Klb2HaA5jGWA1mbEFjxgoQAsHSoeIPZR2oIhTYz
	 R+wMBb6eu09o0/sSy76CFl0IDuVOOW3vYanbS+YTEHh5XO1xb0GynXc9W2t+L1K5Tb0Qw
	 WhFmYk7qn3zMiPHGPsh//06mbDRznCYv5KEmhsseLl94U8SZEvMjrg5qXCGsp19vn5rBa
	 dqjUtPZN0Lg6MAxAlS7gYHslP0Th8vCbJ3+nWEHEb9Mf2KfhhZ2ZtuBoRZewKITkxUFsA
	 U8bCOflAF99ZlNKbdG3nQ2l8xT8OVTbcmq5Pgh9TpnpTVILWtQJL37qHNQHEWPfckRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkdfz2rC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dqnByKl9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA93606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 14:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA93606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkdfz2rC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dqnByKl9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQom61241325
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 14:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZAeVVCmuccBNvScL2KRDha
	w1KcgbVC88vo3d8RdmBgo=; b=pkdfz2rCIyhv1X6tXucVPNeUARnA4hcaIhOv2N
	5ZihIL/toK/upbVFDYfbgIOE+T9TRNaWlYv67HFUlrfX8BCp6/nr4A1nykIj/v1H
	DmkvWzzy9V3YvqgjfMOeNjVWZy+Fzr6FneetSM7qIM9eyBNYI1s/3v6ZTSdHynWo
	O7JXlmBLatB8MxauXUg42yG/rdIWa0ypL3x6zmJxh94CdZNnTtbYXMDFuxtKSzmq
	RKRDI2klVbv6L869mSuG3n6+RVII8JAd7xQVT4VVhGOmosKHbyNK6qHav0cylW7e
	NYcfvfFt1BorOZoccgRw6y6Xzx6LfzH9FxidQPC0ZDxecRVw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7psqge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 14:45:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so113096385a.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 06:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796395548; x=1797000348; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZAeVVCmuccBNvScL2KRDhaw1KcgbVC88vo3d8RdmBgo=;
        b=dqnByKl9hdkpZ8bpeJiq0ZKBJkCGwwFm2sKyFsG7xO88EAvTZ3tWoHHE7EhpymjOW8
         m6MPkm85oZh7jMxXH0ahkos9AY+wQUB9GOschShho4g6NhdHj4yoI8O/wLVECKsPdvdQ
         jrcvSXDAOkeX8r4Olt7ITYVIqnIxwCLuF3r8D28emgPshq5CHQx6y7hS6yAa2fdb0D+5
         YOZx0zos4m7C8t4S2f/Lss7DNW3ezuLT3Afar63Q0L9QARmzQH72Hk+WMzA7KJVP1MHr
         I2iLoFrSHnLGZ/PJLrArEksu/dBZt3TO0R4fUNT5UrU/HLEqh61giykyl8d3RjxB16up
         SrfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395548; x=1797000348;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZAeVVCmuccBNvScL2KRDhaw1KcgbVC88vo3d8RdmBgo=;
        b=Z+o7JpLPV8J1skhMTamu+W1Znr+9homtBxq2tyA6/mbFGtIcbb5FrfaWrunwfs2cGR
         xZTUkhpIstKTAdFBAKJCDaYzle3MnZMJvOUse7XKhXUEbgW9Rs8jjqvB1ymFIF3p9m2k
         J8czuaxDT/Dn7OPj/ddO/AjVzz/1SVy6A5LPpTzOFWyVGIV1mLkg5BHIRdgEypPFv7Jf
         urmgcU3yBcgtp4Bh8yrNJb4NzUbaavd0jmCHpjWGYA0u3H/lg9H8jjNiIcW+bHF0z0r/
         eG4BKFpcBlQXXb8nzEguGfhu5k0DlBLSk4CPYumv76qXXi5/LxISda6832JeWxfT9SyM
         fHJQ==
X-Forwarded-Encrypted: i=1; AL+hErGBwcATO6apUW9hVzzViQtVEyI9aBaEx9SrIJE/XPzsp4tVj0aFIePWGwByFpLv+l68SyQcZ2C8cg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8MTJmFPMHtcCfVe9v3SoUGzpVyy+AHh5ZTSNgdLiJ4d7Atac8f
	BfX6cobie/W0vsdyVCKy0LA0r2c0eKdVwOu7DklFWQDR1m9+DqjbUxF4Hx5m1AYhFbGYK+CWn+C
	AJByk3lr4DkuELaWyBJmuianb7pTCzonNTnXihZPJk5cvMCCH1vHllpH2XlIHhH+bqiJp7tcv
X-Gm-Gg: AZFdTZcoIfsLEn3u7Aia5Vg+dJBfqs3p1DDOkbOfmOe4wPCipwgwS2DHF286bxYD8+a
	nwdmjXI2EbTHoxTB4KLEp9303yq7lkXwnGarOuyY10xrqoP6kk/bE4pftDbYGhhFvl41Mp4wPeX
	MXh70C15t6j19bW+2i5Lrbh9E6MnLPz1uSnBmoOFQXCZMdWr6AGZifF8xBFU7HV6gtluir97ipF
	7qu/u7P0VLIZSgR4mqXXRRwBEnAw4T7LsODcdpHkONda5E36z+pmr5grI7fartbwlJPHkxcTKAv
	eyN/wg+/q84ULlNKxNmlowvpa4DOo/nAg6T8usqdG3750glcPiKgnWhyFS34LDKanQy26DZU2TR
	H/maBE10jzrk30CFfwBqsetS3tDdROMI/simGa7t83Lao67VfdgL5WZ1rmD9pNRvutFOgcAZHe2
	Q939aEB6+Fm/r1pJpmwCiIZDLMgk6gQO23GJvWnfvzG1GJ+e9o5L13Zu74bfz3XMcGhzobCBmsY
	Uo=
X-Received: by 2002:a05:620a:4385:b0:93f:2236:a61 with SMTP id af79cd13be357-94a82ddc571mr333904485a.61.1796395547681;
        Fri, 04 Dec 2026 06:45:47 -0800 (PST)
X-Received: by 2002:a05:620a:4385:b0:93f:2236:a61 with SMTP id af79cd13be357-94a82ddc571mr333893985a.61.1796395546886;
        Fri, 04 Dec 2026 06:45:46 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm258508865e9.11.2026.12.04.06.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:45:46 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 15:45:36 +0100
Subject: [PATCH v2] selftests: cpufreq: Propagate do_test() exit status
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-kselftests-cpufreq-exit-status-v2-1-d7ce1f091383@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBREr0K69hOoItaV9zAsSv2VKlDobwmGc
 HcLXsDNJC+ZvJmFETqDxK7JwhxOhoztI/BDwlQj+yeCeURmPOPnPAa8CVvtkTyBGoJ2OALOxgN
 56QPBsSyErrm4nLhiUTI41GbeB+7VjynUL1R+s26NxpC37rM/mPKt9/fYlEMOWYFCcSlkVhY3S
 5SOQbbKdl0ag1Xrun4BFCkQCeUAAAA=
X-Change-ID: 20261202-kselftests-cpufreq-exit-status-3759fb29842c
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>, Shuah Khan <shuah@kernel.org>,
        Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, linux-pm@vger.kernel.org,
        linux-kselftest@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>,
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2534;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=CPki7RGKYCe0S/8VbvqvHJOH5H7t8qera1ED2kNVN14=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrEtIYBd3zn4x1FJtTFCAVY/UImMKI0L2nj1L7P
 R47PswTriSJAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCaxLSGAAKCRDxFAhMCGER
 EZoHD/0e+Kr2Re9sjvcaAPEqYR+l9zhdrKCbOAUVPtuh5GKUhin7xgxDawwkxgwoBK9y5nJrFY0
 FRSOhz1wFbo0OETA34F8IIaSV2jcrvXgTnugjc1n+2bVUPRD+Pv1SimkvvZL3j+2xpZ3rozVwlK
 fqcIGNB+UslPXr0EPq62gpI5grYeSmQJb+HkFyXKxGCw6iHGkA+aX/g8lQHO+67TaI2dpevSJiU
 UUNQt9T+NMvbGWm4Jbbx1WN3oT/03b/qRFM0OtR1lJ5FJ5n5bk5vkrPdGFsf2uZffUaoB0zyYPB
 vmRMdpxfTDIQLGkyaccUgE1QJoHiUFLwKooqHQyZgYnPk48Hf1hT0mBHw1lrZ5zazOoZx1X8gs1
 yGl6vEPGdU9qOltFyf55HJN3CuPePQcCr0Tl22ZjDh0pKYaqUwJNVEbSPenzClXZ4+oiEjv4e4t
 UEiQM4dpS0xgL4EOKjdMSHLRajrzsIqjYFmGK1PnWcSBCxQGQHQNalrMjKXg02LnoEtb+OvEI8S
 XJ/n3Aim0dlpPU50PMoZFHrrRCOijiDibGg2L9CsRMBLBcLv2ALa99rX6ZmEQ6ZnqsgNponVvTX
 NpioTqE0gpR8/FHq+gqrB+2xHubtd1P0voSMyy2qq31AYuFRTe4Uxf5Pi/76X0ax2iXGFH4pbsR
 ZR6TOsTbFzbEM/g==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX7Qa0NrQXLXXO
 EfHOW7OSa6z9B29unxtueY/wUAFXHLr5CktBz4JMekuv4cZ+nCz4jJ5m8VglnxKqw0BvXE/rW+u
 eQJXP7YWqb5Ui38LDEpxxFrFCQW6y9uk3ht4Cxqt7WWNljt0Rlpt82Zk70W8KC2eB/qjks4J6ir
 exG1CWsEXkw4QJdTLlnQjEfqwUSTe9cVdCCo9GWfYXf9iMjz4Z9moDCtyMAjx6HdPB6abUNw0Ae
 MN1j3KDLQNXS/mT5l0eSLbW/zlYdqlCxm+7eCC9d9q7PzuGrX6bhXROa4TkdPmd9ZFHu8cElyQn
 ZLYTJZDsDNK/Py0I+1do9t3KNBL0f20tlj91cj26YKwv+XSBmhLPlm0VGdVesZH/Fe6uqaSgCMp
 H1zr7ZcWaAnjtLJB3CxRSVvCpkCzs8G+xvqYtOKL/3AQ5UfW5DIOGiGawV1zkogRG2gwLrdRyde
 pqXrZEDFrOH/PC6r36Q==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12d21c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=qHY3v7DV26pRIaW6CNYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX6feJ8ysNR5Tz
 Hf4lftU3kZWhZTFn7v2hjhYUoTyzAA3kL0Wc+UynYpuzNTDFKP2n3vTcSAtgbgerezJLJ4ocJvz
 zhTBm/fw1eIte8v7tzDrodgtor3Civ4=
X-Proofpoint-ORIG-GUID: 242SxNvmlnPVcITWXD0sgOYf9_r921Rv
X-Proofpoint-GUID: 242SxNvmlnPVcITWXD0sgOYf9_r921Rv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040058

main.sh runs do_test through tee and checks ${PIPESTATUS[0]}, but by the
time the "exit ${PIPESTATUS[0]}" in the if body is executed, PIPESTATUS
has already been overwritten by the [ test, so the script exits 0.

The exit status of do_test() has been lost since commit 40d70d4d6097
("selftests: cpufreq: Write test output to stdout as well") moved it
into a pipeline, so that its exit no longer terminates the script.
Commit c7e84706fd3b ("selftests: cpufreq: conform test to TAP") added
the PIPESTATUS check to propagate it, but the check never worked.

As a result, when do_test() bails out, e.g. with "No cpu is managed by
cpufreq core, exiting", the test is reported as passing:

  # Bail out!  No cpu is managed by cpufreq core, exiting
  # # Totals: pass:0 fail:0 xfail:0 xpass:0 skip:0 error:0
  ok 1 selftests: cpufreq: main.sh

This was hit on a Qualcomm Glymur laptop with CONFIG_CPU_FREQ=y but
without CONFIG_ARM_SCMI_CPUFREQ, so no CPU had a cpufreq policy.

Save the pipeline status before testing it, so that the failure is
reported:

  not ok 1 selftests: cpufreq: main.sh # exit=1

Fixes: 40d70d4d6097 ("selftests: cpufreq: Write test output to stdout as well")
Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
Tested on a Qualcomm Glymur laptop without CONFIG_ARM_SCMI_CPUFREQ:
the bail-out was reported as "ok 1" before this change and as "not
ok 1 ... # exit=1" after it.
---
Changes in v2:
- Point Fixes: at 40d70d4d6097, which introduced the issue, and explain
  that c7e84706fd3b's PIPESTATUS check never worked (Zhongqiu Han)
- Link to v1: https://patch.msgid.link/20261202-kselftests-cpufreq-exit-status-v1-1-05e9c2a9a075@oss.qualcomm.com
---
 tools/testing/selftests/cpufreq/main.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cpufreq/main.sh b/tools/testing/selftests/cpufreq/main.sh
index f12ff7416e41..03163cd7813e 100755
--- a/tools/testing/selftests/cpufreq/main.sh
+++ b/tools/testing/selftests/cpufreq/main.sh
@@ -207,8 +207,9 @@ prerequisite
 # Run requested functions
 clear_dumps $OUTFILE
 do_test | tee -a $OUTFILE.txt
-if [ "${PIPESTATUS[0]}" -ne 0 ]; then
-    exit ${PIPESTATUS[0]};
+ret=${PIPESTATUS[0]}
+if [ "$ret" -ne 0 ]; then
+    exit "$ret"
 fi
 dmesg_dumps $OUTFILE
 

---
base-commit: 0df89587a56e0f0392a9d5380334fb87ec4f2690
change-id: 20261202-kselftests-cpufreq-exit-status-3759fb29842c

Best regards,
--  
Loïc Minier <loic.minier@oss.qualcomm.com>

