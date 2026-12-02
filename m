Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245183;
	b=CL9nR0arEs2vneav575jzGnH7TT53nuy31jsL0zU1yghskXL27XIEHzWi2exE6rvF9k+
	 hf61hEOMtvFy0HBP72fLym4l1wi5dNI68Fl2nqUX/PRPItpZEP9aJjWDZsMLh69UFsCMn
	 afgjBkFzDqBTVKBTqDKDpL/JDo+QstX5t0O9EuyKKH04EQPDUNuRrK/EwhcsYlbCWy+j8
	 RO1CWdH2acyaPuRyunN4Q2ERLO2Sp+A2b0ZwhLxpJRR1PyP4AWOsv7TxXRBQ/o0FDmB/6
	 ujL1X0rKKVLqe7jVaiMf8gfIDjDGsd6B6XykRJstTWQ06zkBeXUWub1qF+ffbenyULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245183;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kEe6CFTb+pPk6Y6fQ047Kfp9oK6XxpNzpq6W5PlgcpY=;
	b=o+dvALU0XZ9KDg+rHqMavufV46WM6En3IYn4ayZE4WngTdUzGbmmzqEk8wwMj1pDXzuX
	 K4Eq5mtwsXll/fS3zbaCJJ7ITOAAIMAFuQO7qqHBPM6WLAU6TLCbDoA0gu2i9wz8+UtRq
	 UdLoKRyBjtBaW2oz/FMA5rQmkEZSZsk32rXgHHLiUPc8WIFsMm7Z4fDsReWaETPOiOqrW
	 gO1E5MJJWzyUVNjawrZe3EjuuNJrAlPEoWI5ccAYaIXQV3q3EMZaNTfzjLZTVM3Bp4YT7
	 W+U7rFVIKPtg9rEUbKOAaQrGEg6Ac1DriSc3j5AX2PLokzAku0VluqpIXkxozvOdEHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QkvNp8g5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IENb2ayv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC55A606A322
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 20:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC55A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QkvNp8g5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IENb2ayv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Iu5F73833889
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 20:59:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=kEe6CFTb+pPk6Y6fQ047Kf
	p9oK6XxpNzpq6W5PlgcpY=; b=QkvNp8g5EBDU9gNN5KCOjc8roYdeqtjdYjnJDH
	BBWqE0eLlPZM4sczh2ZoOki2KntpM/ksOVVVJC1Zc72UwLIWBBVHwBtV2qW9sUeE
	DmaD8TMt9DXo25RI8GSBArJhGKWJbQll4ElANXORjlDjkYb2an03dgk7kHyGo+qZ
	B2qntNqtTumCjLSILHL9RjQliJZEDTT4Ch6G2ge186K+iy1JW+53c3N4p65DZohO
	vls8uM8KSMQ6WlJFXA2Kh4sCjuHMxy/vFJk2q3xCd4aqTsCLCcwQ+4LXGRGo6T91
	IB/stvJVIlk3tXUIm5+/ggQSMH6ta4qkFO3NqO55GNd82esw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrt8rdy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 20:59:41 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960131b4eso1464743785a.3
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 12:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796245181; x=1796849981; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kEe6CFTb+pPk6Y6fQ047Kfp9oK6XxpNzpq6W5PlgcpY=;
        b=IENb2ayv+VDOrT82kImFLidSBtye7a2KdLqNGZ5bCEzh1/g2CRkLbB+tjqvJcB7Vvz
         VPMrYB3ApFEcpVFi2/ixpQ1aWGBhWtuJKDTuSv7hQ0deDceQidJwFHbs3jarevNpsv1T
         CoyWhOkDFM2kyvYsK0WP+MUMUFERVKe/p8Lv0YBfInMWnWARZQwMslGXWk1MOyF9vSp6
         2s5T22NM+MsDWbHEuSMGQY3cIIJhKx3jrG5rU9SVbo8urNZk91NEl07craLXAS/EAIYb
         m0AVGhlmJ431JtaFcqgxwDjtR86upVG8imRy4enQd3SOqj5G8eNwIBiXgnZ0qL5Wg9Au
         OsVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245181; x=1796849981;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kEe6CFTb+pPk6Y6fQ047Kfp9oK6XxpNzpq6W5PlgcpY=;
        b=nw+avxIxb/oZTnQyiB8pszVzXjmQFQ7Jn5R4TkQhKGOie9px/yT1opwrqyzBIJNubH
         Xb+NglZTo/QBLsiXQw0XFX3/Wfg1x2txYIa7NAs08h0iMgxD+NYW6JRM+ZuHpr3h0f4n
         shOB2ziS1+QnmrKrI2WCLmKBuVvkAa9XT6Q5OvQtrmZjDBLvH5aVKghvYO8NGiDRVV7X
         Eo5K3KWlZlnoD/7/wSt919rYbUe0Xy8JOBpmJuxBw7EHTM/Vga3mwEF85pAsJ/EICYpi
         J94t9lNJFN8QDjkT8uLi/PQKiv3yUQHVC312UDX2FPrk9+N7DQ3PEBcjsDu1Gl6GTe7P
         W/OA==
X-Forwarded-Encrypted: i=1; AL+hErGUMZfzWgWnBOI1i3mNaw9fmUBsCjBYfcYijox/O4Y0PMcrxz2hRFCajxIRxo8g9ejnBye3ODZ3fQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9nX/JG2RwFube2sJKn+2iImehMMrfZ6wkGhvfm8jfYS3qdVqCh
	6hQ8oL6KLgDr08OZ2YazN4xaQkN9f0qHjiKWNqroJsfj/P4bXl781BQDH2Gv/8loaTTJKH/wRTp
	kvgfO/9G27kmtIzxwgqvPFeMIJ+d5myp/M6dyhUZ0XQNtozCGcyUo4skhzQVWkw==
X-Gm-Gg: AZFdTZdaZMUXy+c+wlsh12anz2nMj/qGNDhYlasrT+K/RletfV5oF2C9MLQuRGQ4AYp
	OCHThDMcKvOPhnN+hyRvZtZNulEYdAIfy4aR9AZPEBDFIk4pKZkXSc0SyCkVr3NUrf4bytM3he+
	ttmx0ktCXQgV/yyrGx409/NCOx06SdBvUW49MmkzyVQu3Dom7Qw2swVkS1cnZXEfuwY9N9GWG2j
	maonuPx0SNpfvR3KJRmqMQY08J00W9Epu70GSQW2pUv2rlUkRduIsLLacY3o9UI/6ausilydMcB
	Itfn+c+mU3CmHLLtfb91zcEtRLfKNDN5y8jg+B2Dksb/WozVr0tRJRBf55hFVJhfPLpD4ZtOq73
	8eNyeZC0FSWaN6/WjU9pSVdg/AoFN1Yr8h+vvdhKx0ENZ0XunbLhcru3L8CtM57MpiwjHZ4jWS5
	09r2uwmDECMMKwJbO/9joiupJIL1zr1XAmWihseZ2vqMOBqF/HkRfi67X8Qc9uItKXe+v3HV3UH
	pk=
X-Received: by 2002:a05:620a:450e:b0:949:6fb1:b422 with SMTP id af79cd13be357-949ba9b7194mr7958769585a.16.1796245180572;
        Wed, 02 Dec 2026 12:59:40 -0800 (PST)
X-Received: by 2002:a05:620a:450e:b0:949:6fb1:b422 with SMTP id af79cd13be357-949ba9b7194mr7958766985a.16.1796245180168;
        Wed, 02 Dec 2026 12:59:40 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm288667115e9.2.2026.12.02.12.59.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:59:39 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 21:59:36 +0100
Subject: [PATCH] selftests: cpufreq: Propagate do_test() exit status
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
Message-Id: <20261202-kselftests-cpufreq-exit-status-v1-1-05e9c2a9a075@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNSw6CQBCE4auQXtuJjE+8inEBYw20GsTpHkNCu
 LsjbCr5Nn9NpIgCpUsxUcRXVN59RrkpyHd134Llnk1u645lHn4qXsGgpuyHFCI+jFGM1WpLyrv
 ToQqNq8575ylHhogg43Jwva3W1Dzg7V+lef4BNpy6r4IAAAA=
X-Change-ID: 20261202-kselftests-cpufreq-exit-status-3759fb29842c
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>, Shuah Khan <shuah@kernel.org>,
        Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, linux-pm@vger.kernel.org,
        linux-kselftest@vger.kernel.org,
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1893;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=/RLzumTmgtX22a9U+VHcc3TNm39Q0rR0obRj7nQGu6c=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrEIa5vyehdRUkO5FmoWWU7IUDSB9icKO3RuhaJ
 PywBikpEZ6JAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCaxCGuQAKCRDxFAhMCGER
 EesID/wP3H3cWB8mvBrZdwKRjkzwOAoyRbbXxmNXsPCJQf+0WMke5/tMnFsjh8MxD/KKVczlw3c
 3B1N82zGNJXxfGCc7OUJBbi4qbEfVislwL6tVS7u0MPxLGtO7IPHW84yb4O3sbvw1pnChZNbPdP
 2CyjhwrimN5v42RrRPIG6B/lwCHEDFKVXsD/VXTiwEPno0/eJu3Da9aRo/bnu62BlmKlfgqoM/+
 coaMx+tPdfiGtJq39zVM+D2HFW6/RK8fGq/8CnmdGdylUP89hTUFYY4hEIkBua94O8uy7oYjk6j
 fQCi6N05KJK6UOyP5bkO0TWgN0xjDxRrF6/xxcCjU9Tg32i4Kzt5Gs2jcCOaTpiAtWBdVzU6QgS
 DxZ/K/Lzs91WNwUsnrvZNrxbWaT/CjpegLkeoNlmXKaZZ6EGu/QURBO/Lf7Y33oc4yIGYGPd8LQ
 xqwaaqPgOVN1kuFxLyUCCOZzcrkgMS2UcZFYz+6eJovT5sqpdgTitZQK8lYJJeY3rMAFKK3nCNr
 womTc3icbYa64MZX02ZApZyUTRlfUdc5T1JHOfKZVlLR3rT9gy4AVrccxLdKjNc5f2RTdZsHcwB
 PuHtknv9lnMF/1Sx42q/3W2kVHnoYyoykU2NRPiHT+qxuvzrYYYne65wD3eCmn0d3bqsXxwbkKk
 EjbFUbzcXZh+crA==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Proofpoint-GUID: 6KMW-WGtDLeVvJsirwyUgU3pETm9hJll
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4MyBTYWx0ZWRfX5iOgI2doG0Z+
 SojodFckEHK+hvV5wHvlkYsYIondyA5dzMInzM5VgVQwgsKqMsrzhpm1u/x0ITJlSgtRQCvjxV8
 amfWH0tQN/DBKTawZF9irYyycZdAHQU=
X-Proofpoint-ORIG-GUID: 6KMW-WGtDLeVvJsirwyUgU3pETm9hJll
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b1086bd cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=lEN1Z-A75MwkIJwrjGQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4MyBTYWx0ZWRfX/kykDPkLoEkj
 WVu1mEmX3OdGSlgj287Atu05OL3oFJwodWBV3TbFUUgNeSbi0F6+ZHUhR/Ib9H+1GK+7PlK7vWd
 Z0RxH0xXsOTrBHiw35BuCp6ODpjGtZUBiHIQ568uomVx4qViI/wu+VPsce05uZIq8Q4bxXShfZE
 cmm1fuBnchN7WgQXfDlbg9f1IBt+kpIJF+GsaHlZAkTiRZz5XVe8uW4SXoAY/Sz185hKIfBK4Jb
 PrK+bX3nongCkilNefiz2Xjbd2T1vxzKExb9wCSHeW/UIkt5zmaXQnp1VKBpgaepr6ZghXKl82y
 V+VtpUbMImFCqKuKkDstyww4GugOTReht3v91kummdiNdEOu0pNAmv1/xNGHwBFvOmQUXF1lxBW
 zC3PvD20eNdw6MlPb0ZljTkYYSNaZ0yW6zD8GPTg/NMAOB9SWnNmvpr3LSSIJLnJ6rs+nvTKS26
 iAqi/H8jlp3XarzEU3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1011 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020083

main.sh runs do_test through tee and checks ${PIPESTATUS[0]}, but by the
time the "exit ${PIPESTATUS[0]}" in the if body is executed, PIPESTATUS
has already been overwritten by the [ test, so the script exits 0.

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

Fixes: c7e84706fd3b ("selftests: cpufreq: conform test to TAP")
Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
Tested on a Qualcomm Glymur laptop without CONFIG_ARM_SCMI_CPUFREQ:
the bail-out was reported as "ok 1" before this change and as "not
ok 1 ... # exit=1" after it.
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

