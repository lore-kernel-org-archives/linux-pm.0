Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900288;
	b=JDQ6IBDETpqHJn7fDR9DhARiPbZzTvFYvgBXSMGamkYoutWhKLfpmv933pdhrmaSeODd
	 gR7Iej2Qn7G78ZZKU/xF+RQuw8j3dUnicfoAoFwhTw0n+kiFsKDH3WYpK9j97rzkccUH5
	 WW/p6C4boVhaQie0P1Zxd5MJaJ9fkqL+8XYsIQ1UogutQqNTz5oH48NEnpBSNOhUEYiqh
	 KFiSuKC73waUuHNkvs0UoSFlq8vvVRZPaPjss43BUNE0m3gaPp+BeRi0GKgQbiFklg9ep
	 hrQnhqYN0F4FZO2y1VkCnOVxtdz1v0UDmM+QRnD6fuvKFezuDvjxj5JXXW9vGq9D5lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N7WJBlJCMlxO0NORLq1YM95CZR+58SFzg6FpjgzGJpw=;
	b=rm2Y8q0e2Sqbjvp9Vi7Zj2+mml1K3aJhgBcCEN+Xv2algAO9bym9erT1LSrPHux56fmj
	 jtb9DymxwScnRX0CPfma65ZCpVDwwPEGLQ//mew6ayOmYd1Tusxv0b3kr322pBJqPbDwl
	 m11mjv2Mlj0h7w41/AW4wgq0A//SyxbCMYS6nfy9SYsP82uzsIfk8OK4ckElXgN3DDskR
	 vIXC8uTKubcLIg6SBvUfwP85b5b4NL5M+RAYweQLQXz+M+LPKTLsxUvwy1L3e9iAtwVuX
	 4o6EUti5avETY6pS+BwZBcr0owHQgVsQ5Mue2b5wWQbXLkiIvWOwt29TWvxabYSXSYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i0Rhx8sV;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEFA606A31F
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 14:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BEFA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i0Rhx8sV
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so63023635e9.0
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 06:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900287; x=1799505087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N7WJBlJCMlxO0NORLq1YM95CZR+58SFzg6FpjgzGJpw=;
        b=i0Rhx8sVqUh2/UlYy1yqcfVc/xXWyJ5J4OTyymc+zPpRfEsunjjU52ywJ2b9z/Ywpf
         JNr7vWV8wS4UwjNCFDXXwfSlIDuj6ifqtngdmCkIxKgGI2r14cfZPoyUrFo3St1z5pII
         cooqHgd2+M6mLsmok2wVt6+X5wE5nkYh7hk7KpGD2JnI90IF1rQvtx4VpUouz2x+Nl2d
         0ytW8k2wKbAB1KVWwaXRmP+kGIplmmNGu6ucR/WWUq8oUe+Q8MxMcLl98hXciyXE8IND
         A+7hQXMr4oDz9XhkZCj7r6WSiwpzQVIyEyCb9tfMQkv8Xe6dw4ouDg2amznegfJS+ziL
         iRsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900287; x=1799505087;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N7WJBlJCMlxO0NORLq1YM95CZR+58SFzg6FpjgzGJpw=;
        b=W6BqnWf/Vqh9w53Hdhz7U9XeJtKFJmmYHBXSArNGVGoCR4TETjENQXFdkOO00pE68q
         7LoDDtoYYJ8v7lFWPAtrtcpDK48MyT2C4jm8lL68VyU0HIZVHitu+swi0KldY+wyDnMi
         GflRU0vYBJgf5kV48dwM7BrQz44rbSJ4k9+ZA3rvWzUo8e535nyFGDGzL5fFufAfB7b7
         Tfnh5oQGa5563+l0LUUnl/+vhJegTNurx2Yhoxhs+5udw43djAHF4kL18hrkVfsFSYu0
         KcRsMLaHhQa5XlxI+RC7/KrxSWxdKHOPqe5Js6iQAIJDLKTKhvrO+GoD1TrFIYztTDpu
         41qw==
X-Forwarded-Encrypted: i=1; AL+hErFK3v/d/RXdA9z0g6lD/NRTq1UcjOuyG3RWXl1jMRnjWE5g11sfiTeU707ACU5BxngXu4bm+TLdkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEYUt9TCIHc+gZn+J3ek4WZbGSTpJZm4iXvaGN5hbaU2Uf+C61F
	hkOJtlWUJBgx+OYk0/r74VofeQ9+sPvaiY8fEn/jT6sVHOVv79P7oMRCA7rgsi/Qjfc=
X-Gm-Gg: AZFdTZfLoonPJ1s50IwaJgeKU6nyXz9wOayKlbUnSmYzL2xDIE7FgcQhY/sBMqNn4wA
	ZJTO+v9mkyStejCj7ycBn74lT3es1/df+38WK6r4Gym+//qx30IONKJx/Srn899nneYZdkkZUdo
	Gayy44Bc/OF8jTXoxVmXXGtYjcdsaWEYl6DIJv3vlC7BUmG2DNMzMyNxRtdhuITLyFXnLONvCrM
	789trge365a2VziwLB2KywPw7I8T9E2CvYOyAahEeQhrXDwuEpIsZ6fB5+2mokrCWzfHI4Xb2LL
	ovFk7BYUrzyrOYmthK6ZMPjTzd4dUeXFzYBagji9neJvp50QL4zAtgXVmAMK1Mxdx1SIeeXWbAP
	HQXSHPyRY3aEh+7umfnGWp1i20pgqRD0bFEvJZKp1qox5Qp6oSwCIWI2T2C06NKCChS4vw6ypu3
	xOTu1ILwREDFwAMimUd1d1PdFSsQwSVEyRcIIhc3w44AFqrJJBIYSB3+6ZSDdUdlnwmBRvES0PD
	xuzC8odj5GOQCPJ4eeFwUTv9MvRLXYiBNclMDgrEB/qHG9sFf/80dwrGpQjekGgsetOk3LmIank
	lKrZcgzis7EPqHEEBSSogPTu3W0FELl1HrWydYwqWLukzUa0jsmbjWXS+5xyGCpAaDvFISyHiLS
	lOs+8FdQ5h3OaIkPmZmFF+GdyYEBd2RSiaD2LYBtoMUwtRYCJwHfupaPlesQ7gyG0TfO12Mmq
X-Received: by 2002:a05:600c:e546:b0:4bd:8494:a60a with SMTP id 5b1f17b1804b1-4bdcf8b1a80mr386694555e9.23.1798900286588;
        Sat, 02 Jan 2027 06:31:26 -0800 (PST)
Received: from localhost.localdomain ([109.236.46.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm523365495e9.0.2027.01.02.06.31.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 06:31:26 -0800 (PST)
From: Stiven Gjekaj <stivenagostingjekaj@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org,
	Stiven Gjekaj <stivenagostingjekaj@gmail.com>
Subject: [PATCH] tools/thermal/tmon: Use the latest sample in the PID controller
Date: Sat,  2 Jan 2027 15:31:16 +0100
Message-ID: <20270102143116.87026-1-stivenagostingjekaj@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

update_thermal_data() stores each temperature sample in the next slot of
trec[], a ring of three records, and points cur_thermal_record at it. The
main loop ignores that index and always passes trec[0] to the PID
controller. With -c, the controller therefore gets a new temperature only
every third interval, and the cooling device can react to a change up to
two intervals late.

Use the current record instead, as show_data_w() already does.

Tested in QEMU (arm64) with a CONFIG_THERMAL_CORE_TESTING zone warming up
by 1 degree per second and a dummy cooling device:

  sampled temperature:       41 42 43 44 45 46 47 48 49
  controller input, before:   0 42 42 42 45 45 45 48 48
  controller input, after:   41 42 43 44 45 46 47 48 49

The leading 0 is slot 0 before its first update.

Not tested on real hardware.

Claude Code found this bug by reading the source. It also wrote the fix,
the test and this changelog, and ran the tests. I read the change and
verified it.

Fixes: 94f69966faf8 ("tools/thermal: Introduce tmon, a tool for thermal subsystem")
Signed-off-by: Stiven Gjekaj <stivenagostingjekaj@gmail.com>
---
 tools/thermal/tmon/tmon.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/thermal/tmon/tmon.c b/tools/thermal/tmon/tmon.c
index 701163b4a..db8f95ae2 100644
--- a/tools/thermal/tmon/tmon.c
+++ b/tools/thermal/tmon/tmon.c
@@ -334,8 +334,8 @@ int main(int argc, char **argv)
 			show_cooling_device();
 		}
 		time_elapsed += ticktime;
-		controller_handler(trec[0].temp[target_tz_index] / 1000, &yk);
-		trec[0].pid_out_pct = yk;
+		controller_handler(trec[cur_thermal_record].temp[target_tz_index] / 1000, &yk);
+		trec[cur_thermal_record].pid_out_pct = yk;
 		if (!dialogue_on)
 			show_control_w();
 		if (tmon_exit)

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.54.0 (Apple Git-157)

