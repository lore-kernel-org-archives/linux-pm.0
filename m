Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005754;
	b=2IQT+ZWH8MKZI7QacX0vCD+Sny5q+4tIl9flHDGa7toZRnZ1bwzeQtCohTGHDtjoGY2V
	 Wrt2xw4TK9szdFcgk1cGj5stj1Mx43DsbFu4112rmoH8PQg46E27kv38psH18g/+M0mgp
	 aehLqDo0M5lyfOocsN3tLCv0mK/tNRulsJ7jqU5nA831LCj/FhwSJ8VNLbWPpAmB+D5wU
	 LDW2Qx65Art3MnIRlmEOHiHxSgeVZ0A7pTDznfBxadTcD7wFaKxGV3YS0gDZccFGAtxX8
	 G0CMlsKlf4ixj4glPRPiVuPGyJCE7hbYobfA1L9qGPhOUKh537V8af+rq2wVpoyRJMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
	b=Om0RC3sbeIsw5V/Qhpqo7iMQtn9cOKwr6riZPcUGNLSYVqNR/O1x7/alo8z3b53SInlX
	 LKPrdnapON4Fb0mx9kQZTG6jKexJ8c85b9owz9x79J8jaZQJaN9OqbxeMp6S9VzjOG1G1
	 Is1Qy4L5VEs1o/YWKM1jXeqJyX5mfelSzXn52Mja5G6zyoGSV/diu5PFuY4kzjFqaTodB
	 BE6UD550uTyXknnE0sGBeAimdTDFxFJr7Bru22U59no51BgWohLkgIuYVp2uGxthq8SnW
	 SwalHtPavigaKrAkt9FgD1BgCsB1IiM1Rpqt90j6P7NbucjKAiTifrqwwbHErl0rmUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ+R7upX;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD04E606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD04E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ+R7upX
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo606377f8f.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005752; x=1797610552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
        b=bZ+R7upX5B4yx16O4nnwwMPAJ38+6H6lmH1YX48upCziOqGfuB29lYOWwYgSgyWvE+
         PffqvOBrHSXpSv1UVLjwDICuhuPKc1J+Ix0k2MIuR9fVyyHv3t9bRjMIJGUyGoBlmLPQ
         8aaVLA+6GCmf106TzDvY0SrvrLrAOMT0wAlQrnURuthmHEyhFAFnLKqphV/AQnjUd2yX
         8pBJC10tX8qpOBBAA3XBBxjHIezr1rQKGS5G2mZmORkm+m9FpAjksqI975FN3yX1ZZ6Y
         sVOqz2vN2X1gHIsFBOUG0sAPtuJWTytUkKT2zC3PbfixNvSah00PKEL5wObNePGeluv8
         Le8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005752; x=1797610552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
        b=dQsgy07t5/njlf3SYv7qONepA8vbhSCiTIo3CWQbivNWvEpzI65jI3SQi1Yx/3wEsu
         BNaKXbrqnhTxa2LicgLrOBtbc/Nr0tZByKP+VOCk/alzIDOo12g6fX/GfKbAUhg+02tG
         /tEpfwoPK98Vi/h+aXnQZzqaF7J42w4rwaekyuPokRFrXOw0KVE1KyOVkT6BNo3USBLl
         DFTSmR979NCNS43w3RqVh8s5nauew5HE/I2P498IRIoMvmdhRQ76HTf2GeGzlJDlCUQ8
         CN/UEE/KhbEcW4XDd3qe/Aud8sN7jWpwwKGC8QS2zy+7OtV17y3mK+VpVtyqA0+F211l
         auBQ==
X-Forwarded-Encrypted: i=1; AL+hErHMgR4vV3qFqiZJPn72e6K3A4OriafoYftVqtmHt8vPYx7usokBl3vjPsq6BqiSNxYEeCa3MBY/VQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHw38CTcENypaggeh8tcfJFxhqvAi2x/OY552NZpk4fRi07+Q2
	/9psiGRNRXR+rEguwr9neTyAFGxvIkVkWwGdxK4lnwJmwp5aKqrl7OtR
X-Gm-Gg: AZFdTZcJhCZdOMKnMH7tXSqTnyWrruP5Nr48FBMEZ1DjffvkTCaTdUW1V1HBRdL3UXA
	D0gXm4Ctkk018B85Mo7ZON/ngAnfpYx9t/jTATj8A4fPAJAy9D/P+oQc2rxPIFX2J/rrMhssqXE
	AGIgHCem1NN1r9IbKQULpOg6B6ifcsf+aMxPvFsRn7CszSvN3hx9FSR3hK5rl+MNq2bXJzGjc9W
	YrXmxCgW45i0XMAqT9uM/Cg9vPL3Hg2+pDXKNavGwrKZNIkpB4ejxr+3M8glSY8ypqPWX2/n5HL
	1BpNA8JiB01dzB9AhfkwyRPVeUu4aNLMLcAWFzwJq7QRG59iWAqvA92bym3bbxDA6pQIyYh+AJ5
	S9+NmK+igJAf0ku/qQptFjlvLAdq7oeJ1TTw/eiZ0tvjrFYBkQqzCarzwQaQ2pI78o32zVq+LCK
	tYR4SrG6ekTGLE3bhUggmsWIKh0Swq1x30zoaRJ2/2id7jxc54Wq9w+0nWd567Y1Z+N2+yayghz
	zMQsIdSM5fK+7cPtRggNCPXGSJuQMFnihdjRN+ItegEMhJskVW2Rbb8sxOWpK5ZpKp1sJ7C8g4E
	FtgnhQnGG1GHa7mkqmE+YNEx7DII6ywqEOTM9xmnrwN0AQmtGvjhAfwjQEs5bY+2MJrUSiM/mij
	jMkUKLutvh8ov5E2XwQ==
X-Received: by 2002:a05:6000:2004:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4e393813044mr4630208f8f.25.1797005751706;
        Fri, 11 Dec 2026 08:15:51 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3ea11bea0sm3490661f8f.5.2026.12.11.08.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:15:51 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Fri, 11 Dec 2026 18:15:41 +0200
Message-ID: <20261211161541.159-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
References: <20261129134442.579-1-tvlad744@gmail.com> <20261129134442.579-2-tvlad744@gmail.com> <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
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

On Fri, Dec 11, 2026 at 04:52:36PM +0100, Konrad Dybcio wrote:
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Hi Konrad,

Thanks for the review and for flagging the Sashiko report earlier. I
addressed all four Sashiko findings in v3 (ucsi_unregister() state
reset and lock in new patches 1-2, ucsi_glink state re-read,
ucsi_register() return check and Fixes tag in patch 3, and
QCOM_BATTMGR_TAOYAO in patch 7). Since patch 3 changed, I did not
carry your Reviewed-by onto it. Sending v3 now.

Best regards,
Vladyslav
